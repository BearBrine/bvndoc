// 轻量 AS3 解析器：只提取包、类/接口声明、成员签名和 ASDoc 注释，函数体整体跳过。
// 既能读去掉函数体的存根，也能读完整反编译源码。

const MODIFIERS = new Set(['public', 'private', 'protected', 'internal', 'static', 'override', 'final', 'native', 'dynamic'])

/** 把源码切成“片段”：doc 注释、声明文本（到 ; 或 { 为止）、以及块的开始/结束 */
function scan(src) {
  const items = []
  let i = 0
  let buf = ''
  const n = src.length
  const flush = (end) => {
    const t = buf.trim()
    if (t) items.push({ kind: 'text', text: t, end })
    buf = ''
  }
  while (i < n) {
    const c = src[i]
    const c2 = src[i + 1]
    if (c === '/' && c2 === '*') {
      const e = src.indexOf('*/', i + 2)
      const stop = e < 0 ? n : e + 2
      if (src[i + 2] === '*' && src[i + 3] !== '/') {
        flush(i)
        items.push({ kind: 'doc', text: src.slice(i, stop) })
      }
      i = stop
      continue
    }
    if (c === '/' && c2 === '/') {
      const e = src.indexOf('\n', i)
      i = e < 0 ? n : e
      continue
    }
    if (c === '"' || c === "'") {
      let j = i + 1
      while (j < n && src[j] !== c) {
        if (src[j] === '\\') j++
        j++
      }
      buf += src.slice(i, j + 1)
      i = j + 1
      continue
    }
    if (c === '{') {
      flush(i)
      items.push({ kind: 'open' })
      i++
      continue
    }
    if (c === '}') {
      flush(i)
      items.push({ kind: 'close' })
      i++
      continue
    }
    if (c === ';') {
      flush(i)
      items.push({ kind: 'semi' })
      i++
      continue
    }
    buf += c
    i++
  }
  flush(n)
  return items
}

function splitTopLevel(s, sep = ',') {
  const out = []
  let depth = 0
  let cur = ''
  let q = null
  for (let i = 0; i < s.length; i++) {
    const c = s[i]
    if (q) {
      cur += c
      if (c === '\\') { cur += s[++i] ?? ''; continue }
      if (c === q) q = null
      continue
    }
    if (c === '"' || c === "'") { q = c; cur += c; continue }
    if ('([<{'.includes(c)) depth++
    if (')]>}'.includes(c)) depth--
    if (c === sep && depth === 0) { out.push(cur.trim()); cur = ''; continue }
    cur += c
  }
  if (cur.trim()) out.push(cur.trim())
  return out
}

function parseParams(s) {
  if (!s.trim()) return []
  return splitTopLevel(s).map((p) => {
    let m = p.match(/^\.\.\.\s*(\w+)(?:\s*:\s*(.+))?$/)
    if (m) return { name: m[1], type: m[2]?.trim() || 'Array', rest: true }
    m = p.match(/^(\w+)\s*(?::\s*([^=]+?))?\s*(?:=\s*([\s\S]+))?$/)
    if (!m) return { name: p, type: '*' }
    return { name: m[1], type: (m[2] || '*').trim(), default: m[3]?.trim() }
  })
}

function readModifiers(words) {
  const mods = []
  while (words.length && MODIFIERS.has(words[0])) mods.push(words.shift())
  return mods
}

function parseMember(text, inInterface) {
  const t = text.replace(/\s+/g, ' ').trim()
  // 去掉元数据标签 [Embed(...)] 等
  const clean = t.replace(/^(\[[^\]]*\]\s*)+/, '')
  const words = clean.split(' ')
  const mods = readModifiers(words)
  const rest = words.join(' ')
  let access = mods.find((m) => ['public', 'private', 'protected', 'internal'].includes(m))
  if (!access) access = inInterface ? 'public' : 'internal'
  const isStatic = mods.includes('static')
  const isOverride = mods.includes('override')

  let m = rest.match(/^function\s+(?:(get|set)\s+)?(\w+)\s*\(([\s\S]*)\)\s*(?::\s*([\w.<>*$]+))?\s*$/)
  if (m) {
    return {
      kind: m[1] ? (m[1] === 'get' ? 'getter' : 'setter') : 'method',
      name: m[2], params: parseParams(m[3]), returns: m[4] || (m[1] === 'set' ? 'void' : '*'),
      access, static: isStatic, override: isOverride,
    }
  }
  m = rest.match(/^(var|const)\s+(\w+)\s*(?::\s*([\w.<>*$]+))?\s*(?:=\s*([\s\S]*))?$/)
  if (m) {
    return { kind: m[1] === 'const' ? 'const' : 'var', name: m[2], type: m[3] || '*', value: m[4]?.trim(), access, static: isStatic }
  }
  return null
}

/** 解析 ASDoc 注释 */
export function parseDoc(raw) {
  if (!raw) return null
  let body = raw.replace(/^\/\*\*/, '').replace(/\*\/$/, '')
  // 去掉行首的 *，但保留 listing 内的缩进
  const lines = body.split(/\r?\n/).map((l) => l.replace(/^\s*\* ?/, ''))
  const doc = { description: '', params: [], see: [], examples: [], tags: {} }
  let cur = { tag: null, text: [] }
  const blocks = []
  let inListing = false
  for (const line of lines) {
    if (!inListing) {
      const tm = line.match(/^\s*@(\w+)\s?(.*)$/)
      if (tm) {
        blocks.push(cur)
        cur = { tag: tm[1], text: [tm[2]] }
        continue
      }
    }
    if (/^\s*```/.test(line)) inListing = !inListing // Markdown 代码块，和 <listing> 一样处理
    else {
      if (/<listing/i.test(line)) inListing = true
      if (/<\/listing>/i.test(line)) inListing = false
    }
    cur.text.push(line)
  }
  blocks.push(cur)
  for (const b of blocks) {
    const text = b.text.join('\n').replace(/^\s+|\s+$/g, '')
    switch (b.tag) {
      case null: doc.description = text; break
      case 'param': {
        const pm = text.match(/^(\w+)\s+([\s\S]*)$/)
        doc.params.push(pm ? { name: pm[1], text: pm[2] } : { name: null, text })
        break
      }
      case 'return': doc.returns = text; break
      case 'see': doc.see.push(text); break
      case 'example': doc.examples.push(text); break
      default:
        (doc.tags[b.tag] ||= []).push(text)
    }
  }
  return doc
}

/** 解析一个 .as 文件，返回类信息（或 null） */
export function parseAS3(src, file = '') {
  const items = scan(src)
  let pkg = null
  let cls = null
  let depth = 0
  let pendingDoc = null
  let classDepth = -1
  let classDoc = null
  const imports = []
  for (let k = 0; k < items.length; k++) {
    const it = items[k]
    if (it.kind === 'doc') { pendingDoc = it.text; continue }
    if (it.kind === 'open') { depth++; continue }
    if (it.kind === 'close') {
      depth--
      if (cls && depth < classDepth) classDepth = -1
      continue
    }
    if (it.kind === 'semi') continue
    const text = it.text
    const next = items[k + 1]
    if (!pkg && /^package\b/.test(text)) {
      pkg = text.replace(/^package\s*/, '').trim()
      pendingDoc = null
      continue
    }
    if (/^import\s/.test(text)) { imports.push(text.replace(/^import\s+/, '').trim()); pendingDoc = null; continue }
    if (!cls) {
      const cm = text.replace(/\s+/g, ' ').match(/^((?:\w+ )*)(class|interface) (\w+)(?: extends ([\w.$ ,]+?))?(?: implements ([\w.$ ,]+))?$/)
      if (cm && next?.kind === 'open') {
        const mods = cm[1].trim().split(' ').filter(Boolean)
        cls = {
          name: cm[3], kind: cm[2], package: pkg ?? '', file, imports,
          access: mods.find((m) => ['public', 'internal'].includes(m)) || 'internal',
          final: mods.includes('final'), dynamic: mods.includes('dynamic'),
          extends: cm[4] ? cm[4].split(',').map((s) => s.trim()) : [],
          implements: cm[5] ? cm[5].split(',').map((s) => s.trim()) : [],
          doc: parseDoc(pendingDoc), rawDoc: pendingDoc, members: [],
        }
        if (cls.kind === 'interface') { cls.implements = cls.extends; cls.extends = [] }
        pendingDoc = null
        classDepth = depth + 1
        continue
      }
    }
    if (cls && depth === classDepth) {
      const mem = parseMember(text, cls.kind === 'interface')
      if (mem) {
        mem.doc = parseDoc(pendingDoc)
        mem.rawDoc = pendingDoc
        if (mem.name === cls.name && mem.kind === 'method') mem.kind = 'constructor'
        cls.members.push(mem)
      }
      pendingDoc = null
      continue
    }
    pendingDoc = null
  }
  return cls
}
