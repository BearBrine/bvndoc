import fs from 'node:fs'
import { fileURLToPath } from 'node:url'
import site from './site.mjs'

const root = new URL('../', import.meta.url)
const read = file => fs.readFileSync(new URL(file, root), 'utf8')
const { origin, base } = site
const url = path => new URL(path.replace(/^\//, ''), new URL(base, origin)).href
const repo = 'https://github.com/BearBrine/bvndoc'
const notice = [
  '> 来源 [BVNDoc](' + repo + ')，非官方社区文档。© 2026 BearBrine 与 BVNDoc 贡献者。',
  '> 原创 API 说明、制作指南和游戏机制文档采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。原创网站代码、生成工具及原创示例代码采用 [MIT](' + repo + '/blob/main/LICENSE-MIT)。',
  '> 各部分沿用原许可，复用请保留来源和声明，并注明修改。游戏及存根等第三方内容另见 [NOTICE](' + repo + '/blob/main/NOTICE.md)。',
].join('\n')
const write = (file, parts) => {
  const text = parts.join('\n\n').replace(/^# .+/, title => title + '\n\n' + notice)
  fs.writeFileSync(new URL('docs/public/' + file, root), text + '\n')
}
const index = [
  '# BVNDoc',
  '> BVN 人物制作 AS3 文档。先确认版本和证据等级。不能将原版 3.3 的调用链直接用于竞技改或 ZNB。',
  '## UTF-8 文本合集',
  '- [游戏机制](' + url('llms-mechanics.txt') + ')\n- [API 参考](' + url('llms-api.txt') + ')',
]
const mechanisms = []
for (const section of ['mechanics', 'guide']) {
  index.push(section === 'guide' ? '## 制作指南' : '## 游戏机制')
  const dir = 'docs/' + section + '/'
  const pages = fs.readdirSync(fileURLToPath(new URL(dir, root))).filter(f => f.endsWith('.md'))
  pages.sort((a,b) => Number(b === 'index.md') - Number(a === 'index.md'))
  const links = []
  for (const file of pages) {
    const text = read(dir + file).trim()
    const title = text.match(/^# (.+)$/m)?.[1] || file
    const page = url(section + '/' + file.replace(/^(index)?\.md$/, '').replace(/\.md$/, ''))
    links.push('- [' + title + '](' + page + ')')
    if (section === 'mechanics') {
      mechanisms.push(text.replace(/\]\((\.\/|\/)([^)]+)\)/g, (_, prefix, target) =>
        '](' + (prefix === '/' ? url(target) : new URL(target, page).href) + ')') + '\n\n原文 ' + page)
    }
  }
  index.push(links.join('\n'))
}

// 只清理页面模板。保留示例中的 AS3 泛型、比较符和注释。
function plain(md) {
  return md.replace(/^---\r?\n[\s\S]*?\r?\n---/, '').split(/(^\x60{3}[\s\S]*?^\x60{3})/gm)
    .map((part, i) => i % 2 ? part : part
      .replace(/<Badge [^>]*text="([^"]*)"[^>]*\/>/g, '[$1]')
      .replace(/<\/?(?:div|span|p|a|code|strong|em|kbd|ul|ol|li|br)\b[^>]*>/gi, '')
      .replace(/ \{#[^}]+\}/g, '')
      .replaceAll('&lt;', '<').replaceAll('&gt;', '>').replaceAll('&quot;', '"').replaceAll('&amp;', '&')
      .replace(/\n{3,}/g, '\n\n')).join('').trim()
}

const api = ['# BVNDoc API 参考\n\n来源为各版本 api-src 的 AS3 签名与 ASDoc 注释。未逐项复核全部实现，暂无说明不代表没有限制。']
for (const v of JSON.parse(read('docs/.vitepress/generated/versions.json'))) {
  const classes = JSON.parse(read('docs/public/api-index-' + v + '.json'))
  index.push('## BVN ' + v + ' API 参考')
  index.push(classes.map(c => '- [' + (c.p ? c.p + '.' : '') + c.n + '](' + url(c.h) + ')').join('\n'))
  for (const c of classes) {
    const src = ['api-src', v, ...c.p.split('.'), c.n + '.as'].filter(Boolean).join('/')
    api.push(plain(read('docs' + c.h + '.md')) + '\n\n来源 ' + src + '\n原文 ' + url(c.h))
  }
}
write('llms.txt', index)
write('llms-mechanics.txt', mechanisms)
write('llms-api.txt', api)
