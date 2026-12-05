// 从 api-src/<版本>/ 下的 .as 文件生成 VitePress API 页面。
// 用法：node scripts/gen-api.mjs            （生成所有版本）
//       node scripts/gen-api.mjs 3.3        （只生成某个版本）
import fs from 'node:fs'
import path from 'node:path'
import { fileURLToPath } from 'node:url'
import { parseAS3 } from './as3-parser.mjs'

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), '..')
const SRC = path.join(ROOT, 'api-src')
const DOCS = path.join(ROOT, 'docs')
const GEN = path.join(DOCS, '.vitepress', 'generated')

const HIDE_TAGS = ['private', 'internal', 'hidden']

// 站点部署路径（例如 GitHub Pages 的 /仓库名/），在 site.config.json 里设置。
// VitePress 会自动给 Markdown 链接加前缀，但不会处理生成的 <a href>，所以这里自己加。
const SITE = JSON.parse(fs.readFileSync(path.join(ROOT, 'site.config.json'), 'utf8'))
const BASE = SITE.base || '/'
const withSiteBase = (md) => (BASE === '/' ? md : md.replace(/href="\//g, `href="${BASE}`))
const writePage = (file, md) => fs.writeFileSync(file, withSiteBase(md))

function walk(d, out = []) {
  for (const f of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, f.name)
    if (f.isDirectory()) walk(p, out)
    else if (p.endsWith('.as')) out.push(p)
  }
  return out
}

const fqn = (c) => (c.package ? c.package + '.' : '') + c.name
const pkgName = (p) => p || '(顶级)'
const pkgSlug = (p) => p || '_toplevel'

// ---------- 文本处理 ----------
const ALLOWED_TAGS = 'p|b|i|u|em|strong|code|br|ul|ol|li|a|span|div|table|thead|tbody|tr|th|td|pre|sup|sub|font|img|hr|h\\d'
const tagRe = new RegExp(`<(\\/?)(${ALLOWED_TAGS})(\\s[^<>]*)?\\/?>`, 'gi')

function escapeText(s) {
  // 保留允许的 HTML 标签，其他 < > 转义；防止 Vue 把 {{ }} 当插值
  const keep = []
  s = s.replace(tagRe, (m) => { keep.push(m); return `\u0000${keep.length - 1}\u0000` })
  s = s.replace(/</g, '&lt;').replace(/>/g, '&gt;')
  s = s.replace(/\{\{/g, '&#123;&#123;').replace(/\}\}/g, '&#125;&#125;')
  s = s.replace(/\u0000(\d+)\u0000/g, (_, i) => keep[+i].replace(/<font[^>]*>|<\/font>/gi, ''))
  return s
}

/** 把 ASDoc 文本（可能含 <listing>）转成 Markdown */
function docToMd(text, ctx) {
  if (!text) return ''
  const parts = text.split(/(<listing[^>]*>[\s\S]*?<\/listing>|^[ \t]*```[^\n]*\n[\s\S]*?^[ \t]*```[ \t]*$)/im)
  return parts.map((part) => {
    // Markdown 代码块：原样保留，没写语言时默认 as3
    const fm = part.match(/^[ \t]*```([^\n]*)\n([\s\S]*?)\n?[ \t]*```[ \t]*$/)
    if (fm) return `\n\n\`\`\`${fm[1].trim() || 'as3'}\n${fm[2].replace(/\s+$/, '')}\n\`\`\`\n\n`
    const lm = part.match(/^<listing[^>]*>([\s\S]*?)<\/listing>$/i)
    if (lm) {
      let code = lm[1].replace(/^\s*\n/, '').replace(/\s+$/, '')
      code = code.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&')
      return `\n\n\`\`\`as3\n${code}\n\`\`\`\n\n`
    }
    let t = part.split('\n').map((l) => l.trim()).join('\n')
    // asdoc 习惯用英文句点结束首句，中文后面换成句号读起来更顺
    t = t.replace(/([㐀-鿿）」”])\.(?=\s|$|<)/g, '$1。')
    t = escapeText(t)
    t = linkify(t, ctx)
    // asdoc 里 <p> 自成段落；Markdown 中保证块级 HTML 前后有空行
    t = t.replace(/\s*<(\/?)(p|ul|ol|table)>\s*/gi, (m, slash, tag) => `\n\n<${slash}${tag}>\n\n`)
    t = t.replace(/<\/?p>/gi, '')
    return t
  }).join('').replace(/\n{3,}/g, '\n\n').trim()
}

/** 自动给正文里出现的已知类名 / 类名.成员 加链接（不处理代码块和标签内部） */
function linkify(t, ctx) {
  if (!ctx) return t
  return t.replace(/(<a\b[\s\S]*?<\/a>|<code>[\s\S]*?<\/code>|<[^>]+>)|\b([A-Z]\w+)(?:\.(\w+)(\(\))?)?/g, (m, tag, cls, mem, call) => {
    if (tag) return tag
    const target = ctx.resolveClass(cls)
    if (!target) return m
    if (target === ctx.self && !mem) return m
    let href = ctx.href(target)
    if (mem) {
      if (target.memberNames.has(mem)) href += '#' + anc(target, mem)
      else return `<a href="${ctx.href(target)}">${cls}</a>.${mem}${call || ''}`
    }
    return `<a href="${href}">${m}</a>`
  })
}

function firstSentence(md) {
  if (!md) return ''
  const plain = md.replace(/```[\s\S]*?```/g, '').split(/\n\n/)[0].replace(/\n/g, ' ').trim()
  const m = plain.match(/^([\s\S]*?[。.！!？?])(\s|$)/)
  let s = (m ? m[1] : plain)
  s = s.replace(/[.。]$/, '')
  return s.replace(/\|/g, '\\|')
}

function isCommon(doc) {
  return !!doc && /^\s*【常用】/.test(doc.description)
}
function stripCommon(s) {
  return (s || '').replace(/^\s*【常用】/, '')
}

/** 成员锚点：传成员对象时取它自己的，否则按名字取第一个 */
const anc = (c, name, m) => (m && c.anchorOf?.get(m)) || c.anchorOf?.get(name) || name

const inlineCode = (s) => '`' + String(s).replace(/`/g, '\\`') + '`'

// ---------- 版本生成 ----------
function genVersion(ver) {
  const dir = path.join(SRC, ver)
  const meta = fs.existsSync(path.join(dir, '_meta.json')) ? JSON.parse(fs.readFileSync(path.join(dir, '_meta.json'), 'utf8')) : {}
  const classes = []
  for (const f of walk(dir)) {
    const c = parseAS3(fs.readFileSync(f, 'utf8'), path.relative(dir, f))
    if (!c) continue
    if (c.access !== 'public') continue
    if (c.doc && HIDE_TAGS.some((t) => c.doc.tags[t])) continue
    classes.push(c)
  }
  const byFqn = new Map(classes.map((c) => [fqn(c), c]))
  const byName = new Map()
  for (const c of classes) {
    if (!byName.has(c.name)) byName.set(c.name, [])
    byName.get(c.name).push(c)
  }
  const base = `/api/${ver}/`
  const href = (c) => `${base}${pkgSlug(c.package)}/${c.name}`

  // 解析类型名 → 类（考虑 import 和同包）
  function resolveIn(c, name) {
    if (!name) return null
    name = name.replace(/^Vector\.<(.+)>$/, '$1')
    if (byFqn.has(name)) return byFqn.get(name)
    const imp = c.imports.find((i) => i.endsWith('.' + name))
    if (imp && byFqn.has(imp)) return byFqn.get(imp)
    const same = byFqn.get((c.package ? c.package + '.' : '') + name)
    if (same) return same
    const list = byName.get(name)
    return list && list.length === 1 ? list[0] : null
  }

  // 成员整理：合并 getter/setter，过滤非 public
  for (const c of classes) {
    const props = new Map()
    c.methods = []
    c.props = []
    c.consts = []
    c.ctor = null
    for (const m of c.members) {
      if (m.access !== 'public') continue
      if (m.doc && HIDE_TAGS.some((t) => m.doc.tags[t])) continue
      if (m.kind === 'constructor') { c.ctor = m; continue }
      if (m.kind === 'method') { c.methods.push(m); continue }
      if (m.kind === 'const') { c.consts.push(m); continue }
      const key = (m.static ? 's:' : '') + m.name
      let p = props.get(key)
      if (!p) {
        p = { kind: 'prop', name: m.name, static: m.static, type: '*', read: false, write: false, doc: null, isVar: m.kind === 'var' }
        props.set(key, p)
        c.props.push(p)
      }
      if (m.kind === 'var') { p.read = p.write = true; p.type = m.type; p.value = m.value }
      if (m.kind === 'getter') { p.read = true; p.type = m.returns; p.override ||= m.override }
      if (m.kind === 'setter') { p.write = true; if (p.type === '*') p.type = m.params[0]?.type || '*' }
      if (m.doc && (!p.doc || m.kind === 'getter')) p.doc = m.doc
    }
    // 锚点：直接用成员名，重名（如同名的 static 和实例成员）时加后缀
    c.anchorOf = new Map()
    const used = new Set(['constructor'])
    for (const m of [...c.props, ...c.methods, ...c.consts]) {
      let id = m.name
      if (used.has(id)) id = m.name + (m.static ? '-static' : '-' + (m.kind || 'member'))
      let n = 2
      while (used.has(id)) id = m.name + '-' + n++
      used.add(id)
      c.anchorOf.set(m, id)
      if (!c.anchorOf.has(m.name)) c.anchorOf.set(m.name, id)
    }
    c.memberNames = new Set([...c.methods, ...c.props, ...c.consts].map((m) => m.name))
  }
  // 继承链与子类
  for (const c of classes) {
    c.superClass = c.extends[0] ? resolveIn(c, c.extends[0]) : null
    c.superName = c.extends[0] || null
    c.ifaces = c.implements.map((n) => ({ name: n, cls: resolveIn(c, n) }))
    c.subclasses = []
    c.implementors = []
  }
  for (const c of classes) {
    if (c.superClass) c.superClass.subclasses.push(c)
    for (const i of c.ifaces) if (i.cls) i.cls.implementors.push(c)
  }
  const featured = new Map((meta.featured || []).map((f) => [f.class, f]))

  // ---------- 输出 ----------
  const outDir = path.join(DOCS, 'api', ver)
  fs.rmSync(outDir, { recursive: true, force: true })
  fs.mkdirSync(outDir, { recursive: true })

  const searchIndex = []
  const packages = new Map()
  for (const c of classes) {
    if (!packages.has(c.package)) packages.set(c.package, [])
    packages.get(c.package).push(c)
  }
  const pkgList = [...packages.keys()].sort((a, b) => a.localeCompare(b))
  for (const p of pkgList) packages.get(p).sort((a, b) => a.name.localeCompare(b.name))

  for (const c of classes) {
    const ctx = {
      resolveClass: (n) => resolveIn(c, n),
      href,
      self: c,
    }
    const typeLink = (t) => {
      if (!t) return ''
      const vm = t.match(/^Vector\.<(.+)>$/)
      const inner = vm ? vm[1] : t
      const tc = resolveIn(c, inner)
      const label = escapeText(t)
      if (!tc) return `<span class="as-type">${label}</span>`
      return vm ? `<span class="as-type">Vector.&lt;<a href="${href(tc)}">${inner}</a>&gt;</span>` : `<span class="as-type"><a href="${href(tc)}">${label}</a></span>`
    }
    const seeLink = (s) => {
      const m = s.match(/^(\S+)(?:\s+([\s\S]+))?$/)
      if (!m) return escapeText(s)
      let [, ref, label] = m
      let [clsPart, memPart] = ref.split('#')
      memPart = memPart?.replace(/\(\)$/, '')
      let tc = clsPart ? resolveIn(c, clsPart) : c
      if (!tc && clsPart && /\.\w+\(\)$/.test(clsPart)) {
        // 形如 FighterMain.idle()
        const mm = clsPart.match(/^(.*)\.(\w+)\(\)$/)
        tc = resolveIn(c, mm[1]); memPart = mm[2]
      }
      if (!tc) return `<code>${escapeText(ref)}</code>${label ? ' ' + escapeText(label) : ''}`
      const h = href(tc) + (memPart ? '#' + anc(tc, memPart) : '')
      const text = label || (memPart ? (clsPart ? tc.name + '.' : '') + memPart + (ref.includes('()') ? '()' : '') : tc.name)
      return `<a href="${h}">${escapeText(text)}</a>`
    }
    const sinceBadge = (doc) => (doc?.tags.since || []).map((s) => ` <Badge type="warning" text="${escapeText(s.replace(/^BVN\s*/i, ''))} 起" />`).join('')
    const deprecatedBadge = (doc) => (doc?.tags.deprecated ? ' <Badge type="danger" text="已废弃" />' : '')

    const L = []
    const f = featured.get(fqn(c))
    const desc = c.doc ? docToMd(stripCommon(c.doc.description), ctx) : ''
    L.push('---')
    L.push(`title: ${c.name}`)
    L.push('outline: [2, 3]')
    L.push(`asClass: ${JSON.stringify(fqn(c))}`)
    L.push(`asVersion: ${JSON.stringify(ver)}`)
    L.push('---')
    L.push('')
    L.push(`# ${c.name} <Badge type="info" text="${c.kind === 'interface' ? '接口' : '类'}" />${f ? ' <Badge type="tip" text="常用" />' : ''}${sinceBadge(c.doc)}`)
    L.push('')
    L.push('<div class="as-meta">')
    L.push('')
    L.push(`| | |\n|---|---|`)
    L.push(`| 包 | <a href="${base}${pkgSlug(c.package)}/">${pkgName(c.package)}</a> |`)
    if (f?.alias) L.push(`| 人物脚本中 | <code>${f.alias}</code> |`)
    // 继承链
    if (c.superName) {
      const chain = [`<code>${c.name}</code>`]
      let cur = c
      const seen = new Set()
      while (cur && cur.superName && !seen.has(cur)) {
        seen.add(cur)
        const sc = cur.superClass
        chain.push(sc ? `<a href="${href(sc)}">${sc.name}</a>` : `<code>${escapeText(cur.superName)}</code>`)
        cur = sc
      }
      L.push(`| 继承 | ${chain.join(' → ')} |`)
    }
    if (c.ifaces.length) L.push(`| ${c.kind === 'interface' ? '扩展' : '实现'} | ${c.ifaces.map((i) => (i.cls ? `<a href="${href(i.cls)}">${i.name}</a>` : `<code>${i.name}</code>`)).join('、')} |`)
    if (c.subclasses.length) L.push(`| 子类 | ${c.subclasses.map((s) => `<a href="${href(s)}">${s.name}</a>`).join('、')} |`)
    if (c.implementors.length) L.push(`| 实现者 | ${c.implementors.map((s) => `<a href="${href(s)}">${s.name}</a>`).join('、')} |`)
    L.push(`| 版本 | BVN ${ver} |`)
    L.push('')
    L.push('</div>')
    L.push('')
    if (desc) { L.push(desc); L.push('') } else if (f?.note) { L.push(f.note); L.push('') }
    if (c.doc?.examples.length) {
      L.push('**示例**')
      L.push('')
      for (const e of c.doc.examples) { L.push(docToMd(e, ctx)); L.push('') }
    }
    if (c.doc?.see.length) { L.push(`**另请参阅：** ${c.doc.see.map(seeLink).join('、')}`); L.push('') }

    const searchMembers = []
    // 汇总表
    // 两列：签名（名称、参数、类型合在一起）| 简介
    const sumRow = (name, anchor, typeOrSig, doc, extra = '') =>
      `| <a class="as-name" href="#${anchor}">${name}</a>${typeOrSig ? '<span class="as-colon">:</span>' + typeOrSig : ''}${extra} | ${firstSentence(docToMd(stripCommon(doc?.description), ctx)) || '<span class="as-empty">—</span>'} |`
    const commonMark = (doc) => (isCommon(doc) ? ' <Badge type="tip" text="常用" />' : '')
    const propType = (p) => typeLink(p.type)
    const sigOf = (m) => `${m.name}<span class="as-params">(${m.params.map((p) => (p.rest ? '...' + p.name : p.name)).join(', ')})</span>`

    const allProps = [...c.props].sort((a, b) => a.name.localeCompare(b.name))
    const allMethods = [...c.methods].sort((a, b) => a.name.localeCompare(b.name))
    const allConsts = [...c.consts]

    if (allProps.length) {
      L.push('## 属性')
      L.push('')
      L.push('<div class="as-summary">\n')
      L.push('| 属性 | 说明 |\n|---|---|')
      for (const p of allProps) L.push(sumRow(p.name, anc(c, p.name, p), propType(p), p.doc, (p.static ? ' <Badge text="static" />' : '') + commonMark(p.doc)))
      L.push('', '</div>', '')
    }
    if (allMethods.length || c.ctor) {
      L.push('## 方法')
      L.push('')
      L.push('<div class="as-summary">\n')
      L.push('| 方法 | 说明 |\n|---|---|')
      if (c.ctor) L.push(sumRow(sigOf(c.ctor), 'constructor', '', c.ctor.doc, ' <Badge type="info" text="构造" />'))
      for (const m of allMethods) L.push(sumRow(sigOf(m), anc(c, m.name, m), typeLink(m.returns), m.doc, (m.static ? ' <Badge text="static" />' : '') + commonMark(m.doc)))
      L.push('', '</div>', '')
    }
    if (allConsts.length) {
      L.push('## 常量')
      L.push('')
      L.push('<div class="as-summary">\n')
      L.push('| 常量 | 说明 |\n|---|---|')
      for (const k of allConsts) L.push(sumRow(k.name, anc(c, k.name, k), typeLink(k.type) + (k.value ? `<span class="as-value"> = ${escapeText(k.value)}</span>` : ''), k.doc, k.static ? '' : ''))
      L.push('', '</div>', '')
    }
    // 继承的成员
    const inherited = []
    {
      let cur = c.superClass
      const seen = new Set([c])
      const own = new Set(c.memberNames)
      while (cur && !seen.has(cur)) {
        seen.add(cur)
        const names = [...cur.methods.map((m) => ({ n: m.name, label: m.name + '()' })), ...cur.props.map((p) => ({ n: p.name, label: p.name }))]
          .filter((x) => !own.has(x.n))
          .sort((a, b) => a.n.localeCompare(b.n))
        names.forEach((x) => own.add(x.n))
        if (names.length) inherited.push({ cls: cur, names })
        cur = cur.superClass
      }
    }
    if (inherited.length) {
      L.push('## 继承的成员')
      L.push('')
      L.push('<div class="as-inherited">')
      L.push('')
      for (const g of inherited) {
        L.push(`**来自 <a href="${href(g.cls)}">${g.cls.name}</a>：** ` + g.names.map((x) => `<a href="${href(g.cls)}#${anc(g.cls, x.n)}">${escapeText(x.label)}</a>`).join('、'))
        L.push('')
      }
      L.push('</div>', '')
    }

    const detail = (m, kind) => {
      const doc = m.doc
      const anchor = kind === 'ctor' ? 'constructor' : anc(c, m.name, m)
      const title = kind === 'ctor' ? `${m.name}()` : kind === 'method' ? `${m.name}()` : m.name
      const badges = (m.static ? ' <Badge text="static" />' : '') + commonMark(doc) + sinceBadge(doc) + deprecatedBadge(doc) +
        (kind === 'prop' && m.read && !m.write ? ' <Badge type="info" text="只读" />' : '') +
        (kind === 'prop' && !m.read && m.write ? ' <Badge type="info" text="只写" />' : '')
      L.push('<div class="as-member">', '')
      L.push(`### ${title}${badges} {#${anchor}}`)
      L.push('')
      let sig
      if (kind === 'method' || kind === 'ctor') {
        const ps = m.params.map((p) => (p.rest ? `...${p.name}` : `${p.name}:${p.type}${p.default !== undefined ? ' = ' + p.default : ''}`)).join(', ')
        sig = `public ${m.static ? 'static ' : ''}${m.override ? 'override ' : ''}function ${m.name}(${ps})${kind === 'ctor' ? '' : ':' + m.returns}`
      } else if (kind === 'const') {
        sig = `public ${m.static ? 'static ' : ''}const ${m.name}:${m.type}${m.value ? ' = ' + m.value : ''}`
      } else if (m.isVar) {
        sig = `public ${m.static ? 'static ' : ''}var ${m.name}:${m.type}${m.value ? ' = ' + m.value : ''}`
      } else {
        const lines = []
        if (m.read) lines.push(`public ${m.static ? 'static ' : ''}function get ${m.name}():${m.type}`)
        if (m.write) lines.push(`public ${m.static ? 'static ' : ''}function set ${m.name}(value:${m.type}):void`)
        sig = lines.join('\n')
      }
      L.push('```as3\n' + sig + '\n```')
      L.push('')
      const d = docToMd(stripCommon(doc?.description), ctx)
      if (d) { L.push(d); L.push('') }
      if (kind === 'method' || kind === 'ctor') {
        if (m.params.length) {
          L.push('<p class="as-label">参数</p>')
          L.push('')
          L.push('<div class="as-summary as-params-table">\n')
          L.push('| 参数 | 类型 | 默认值 | 说明 |\n|---|---|---|---|')
          m.params.forEach((p, i) => {
            const pd = doc?.params.find((x) => x.name === p.name) || (doc?.params[i] && !doc.params[i].name ? doc.params[i] : null)
            let text = pd?.text || ''
            // 允许写成 "@param v 类型名 说明"，去掉重复的类型名
            text = text.replace(new RegExp('^' + p.type.replace(/[.*+?^${}()|[\]\\<>]/g, '\\$&') + '\\s+'), '')
            L.push(`| <span class="as-name">${p.rest ? '...' : ''}${p.name}</span> | ${typeLink(p.type)} | ${p.default !== undefined ? '<code>' + escapeText(p.default) + '</code>' : ''} | ${docToMd(text, ctx).replace(/\n+/g, ' ').replace(/\|/g, '\\|')} |`)
          })
          L.push('', '</div>', '')
        }
        if (kind === 'method' && m.returns !== 'void') {
          let r = doc?.returns || ''
          r = r.replace(new RegExp('^' + m.returns.replace(/[.*+?^${}()|[\]\\<>]/g, '\\$&') + '\\s+'), '')
          L.push(`<p class="as-label">返回</p>\n\n${typeLink(m.returns)}${r ? ' — ' + docToMd(r, ctx).replace(/\n+/g, ' ') : ''}`)
          L.push('')
        }
      }
      if (doc?.tags.default) { L.push(`<p class="as-label">默认值</p>

<code>${escapeText(doc.tags.default[0])}</code>`); L.push('') }
      for (const note of doc?.tags.throws || []) { L.push(`**抛出** ${escapeText(note)}`); L.push('') }
      if (doc?.tags.deprecated) { L.push(`::: danger 已废弃\n${docToMd(doc.tags.deprecated[0], ctx) || '不再推荐使用。'}\n:::`); L.push('') }
      if (doc?.examples.length) {
        L.push('<p class="as-label">示例</p>')
        L.push('')
        for (const e of doc.examples) { L.push(docToMd(e, ctx)); L.push('') }
      }
      if (doc?.see.length) { L.push(`<p class="as-label">另请参阅</p>\n\n${doc.see.map(seeLink).join('、')}`); L.push('') }
      if (!doc) { L.push('<p class="as-nodoc">暂无说明。</p>'); L.push('') }
      L.push('</div>', '')
      searchMembers.push({ n: m.name, k: kind, a: anchor, s: firstSentence(docToMd(stripCommon(doc?.description), null)).replace(/<[^>]+>/g, ''), c: isCommon(doc) ? 1 : 0, st: m.static ? 1 : 0 })
    }

    if (allProps.length) {
      L.push('## 属性详情')
      L.push('')
      for (const p of c.props) detail(p, 'prop')
    }
    if (c.ctor || allMethods.length) {
      L.push('## 方法详情')
      L.push('')
      if (c.ctor) detail(c.ctor, 'ctor')
      for (const m of c.methods) detail(m, 'method')
    }
    if (allConsts.length) {
      L.push('## 常量详情')
      L.push('')
      for (const k of c.consts) detail(k, 'const')
    }

    const file = path.join(outDir, pkgSlug(c.package), c.name + '.md')
    fs.mkdirSync(path.dirname(file), { recursive: true })
    writePage(file, L.join('\n'))
    searchIndex.push({
      n: c.name, p: c.package, k: c.kind, h: href(c), f: f ? 1 : 0, al: f?.alias || '',
      s: f?.note || firstSentence(desc).replace(/<[^>]+>/g, ''), m: searchMembers,
    })
  }

  // 包页面
  for (const p of pkgList) {
    const L = ['---', `title: ${pkgName(p)}`, '---', '', `# ${pkgName(p)} <Badge type="info" text="包" />`, '']
    if (meta.packages?.[p]) L.push(meta.packages[p], '')
    L.push('| 类 | 说明 |\n|---|---|')
    for (const c of packages.get(p)) {
      const f = featured.get(fqn(c))
      L.push(`| <a href="${href(c)}">${c.name}</a>${c.kind === 'interface' ? ' <Badge type="info" text="接口" />' : ''}${f ? ' <Badge type="tip" text="常用" />' : ''} | ${f?.note || firstSentence(c.doc ? docToMd(stripCommon(c.doc.description), null) : '')} |`)
    }
    fs.mkdirSync(path.join(outDir, pkgSlug(p)), { recursive: true })
    writePage(path.join(outDir, pkgSlug(p), 'index.md'), L.join('\n'))
  }

  // 版本首页
  {
    const L = ['---', `title: ${meta.title || 'BVN ' + ver} API`, 'outline: [2, 2]', '---', '', `# ${meta.title || 'BVN ' + ver} API 参考`, '']
    if (meta.description) L.push(meta.description, '')
    L.push(`共 ${classes.length} 个类和接口，${pkgList.length} 个包。想按名字找类或方法，可以用 <a href="${base}all">全部类与成员</a> 页面过滤，或按 <kbd>Ctrl</kbd> + <kbd>K</kbd> 全局搜索。`, '')
    if (featured.size) {
      L.push('## 人物制作常用', '')
      L.push('| 类 | 人物脚本中 | 用途 |\n|---|---|---|')
      for (const fe of meta.featured) {
        const c = byFqn.get(fe.class)
        if (!c) { console.warn(`[${ver}] featured 类不存在：${fe.class}`); continue }
        L.push(`| <a href="${href(c)}">${c.name}</a> | ${fe.alias ? '<code>' + fe.alias + '</code>' : ''} | ${fe.note || ''} |`)
      }
      L.push('')
    }
    L.push('## 全部包', '')
    L.push('| 包 | 类数 | 说明 |\n|---|---|---|')
    for (const p of pkgList) L.push(`| <a href="${base}${pkgSlug(p)}/">${pkgName(p)}</a> | ${packages.get(p).length} | ${meta.packages?.[p] || ''} |`)
    writePage(path.join(outDir, 'index.md'), L.join('\n'))
  }
  // 全部类与成员（交互页面）
  fs.writeFileSync(path.join(outDir, 'all.md'), ['---', 'title: 全部类与成员', 'aside: false', 'search: false', '---', '', '# 全部类与成员', '', `<ApiIndex version="${ver}" />`].join('\n'))

  // 侧边栏
  const sidebar = [
    { text: `BVN ${ver}`, items: [{ text: '概览', link: base }, { text: '全部类与成员', link: base + 'all' }] },
  ]
  if (featured.size) {
    sidebar.push({
      text: '人物制作常用', collapsed: false,
      items: meta.featured.filter((fe) => byFqn.has(fe.class)).map((fe) => {
        const c = byFqn.get(fe.class)
        return { text: c.name, link: href(c) }
      }),
    })
  }
  for (const p of pkgList) {
    sidebar.push({
      text: pkgName(p), collapsed: true, link: `${base}${pkgSlug(p)}/`,
      items: packages.get(p).map((c) => ({ text: c.name, link: href(c) })),
    })
  }
  fs.mkdirSync(GEN, { recursive: true })
  fs.writeFileSync(path.join(GEN, `sidebar-${ver}.json`), JSON.stringify(sidebar, null, 1))
  fs.writeFileSync(path.join(DOCS, 'public', `api-index-${ver}.json`), JSON.stringify(searchIndex))
  const documented = classes.reduce((a, c) => a + [...c.props, ...c.methods, ...c.consts].filter((m) => m.doc).length, 0)
  const total = classes.reduce((a, c) => a + c.props.length + c.methods.length + c.consts.length, 0)
  console.log(`[${ver}] ${classes.length} 个类，${pkgList.length} 个包，${total} 个成员（已写说明 ${documented}）`)
  return { ver, classes: classes.length }
}

fs.mkdirSync(path.join(DOCS, 'public'), { recursive: true })
const only = process.argv[2]
const versions = fs.readdirSync(SRC, { withFileTypes: true }).filter((d) => d.isDirectory() && (!only || d.name === only)).map((d) => d.name)
const done = versions.map(genVersion)
fs.mkdirSync(GEN, { recursive: true })
fs.writeFileSync(path.join(GEN, 'versions.json'), JSON.stringify(done.map((d) => d.ver)))
