import { defineConfig, type DefaultTheme } from 'vitepress'
import fs from 'node:fs'
import path from 'node:path'

const GEN = path.resolve(__dirname, 'generated')
const readJSON = (f: string, d: any) => (fs.existsSync(path.join(GEN, f)) ? JSON.parse(fs.readFileSync(path.join(GEN, f), 'utf8')) : d)

/** 已生成 API 的版本 */
const apiVersions: string[] = readJSON('versions.json', [])
/** 版本列表：只显示 api-src 里已有的版本。以后加入 api-src/3.x/ 后会自动出现在版本菜单里 */
const ALL_VERSIONS = apiVersions
const DEFAULT_VERSION = '3.3'

const guideSidebar: DefaultTheme.SidebarItem[] = [
  {
    text: '开始',
    items: [
      { text: '关于本文档', link: '/guide/' },
      { text: '版本说明', link: '/guide/versions' },
    ],
  },
  {
    text: '人物制作',
    items: [
      { text: '人物 SWF 结构', link: '/guide/fighter-swf' },
      { text: '元件实例名约定', link: '/guide/naming' },
      { text: '帧标签', link: '/guide/frame-labels' },
      { text: '纽带（出招窗口）', link: '/guide/actions' },
      { text: '攻击定义 defineAction', link: '/guide/define-action' },
      { text: '动态调整攻击数据', link: '/guide/dynamic-hitvo' },
      { text: '飞行道具 fire', link: '/guide/bullet' },
      { text: '攻击物 addAttacker', link: '/guide/attacker' },
      { text: '辅助', link: '/guide/assister' },
    ],
  },
  {
    text: '参考',
    items: [
      { text: '操作与术语对照', link: '/guide/operations' },
      { text: '常量速查', link: '/guide/constants' },
      { text: '常见示例', link: '/guide/examples' },
    ],
  },
  {
    text: '参与编写',
    items: [{ text: '如何编写 API 注释', link: '/guide/contributing' }],
  },
]

const sidebar: DefaultTheme.Sidebar = { '/guide/': guideSidebar }
sidebar['/mechanics/'] = [{
  text: '游戏机制',
  items: [
    { text: '版本与证据', link: '/mechanics/' },
    { text: '游戏刻与更新顺序', link: '/mechanics/update' },
    { text: '动作与时间轴', link: '/mechanics/timeline' },
    { text: '输入与取消窗口', link: '/mechanics/input' },
    { text: '判定与运行时信息', link: '/mechanics/hits' },
  ],
}]
for (const v of apiVersions) sidebar[`/api/${v}/`] = readJSON(`sidebar-${v}.json`, [])
sidebar['/api/'] = [
  {
    text: 'API 版本',
    items: ALL_VERSIONS.map((v) => ({ text: `BVN ${v}`, link: `/api/${v}/` })),
  },
]

/** 部署路径：GitHub Pages 项目站点是 /仓库名/，自己的域名是 /。在根目录 site.config.json 里改 */
const SITE = JSON.parse(fs.readFileSync(path.resolve(__dirname, '../../site.config.json'), 'utf8'))

export default defineConfig({
  base: SITE.base || '/',
  lang: 'zh-CN',
  title: 'BVN API 文档',
  description: '死神vs火影 人物制作 AS3 API 文档',
  cleanUrls: true,
  lastUpdated: true,
  srcExclude: ['**/README.md'],
  head: [['meta', { name: 'theme-color', content: '#e0662b' }]],
  markdown: {
    languageAlias: { as3: 'actionscript-3', as: 'actionscript-3' },
    lineNumbers: false,
  },
  themeConfig: {
    nav: [
      { text: '指南', link: '/guide/', activeMatch: '/guide/' },
      { text: '游戏机制', link: '/mechanics/', activeMatch: '/mechanics/' },
      { text: 'API 参考', link: `/api/${DEFAULT_VERSION}/`, activeMatch: '/api/' },
      { text: '全部类与成员', link: `/api/${DEFAULT_VERSION}/all` },
      // 只有一个版本时不显示版本菜单
      ...(ALL_VERSIONS.length > 1
        ? [{ text: '版本', items: ALL_VERSIONS.map((v) => ({ text: `BVN ${v}`, link: `/api/${v}/` })) }]
        : []),
    ],
    sidebar,
    outline: { level: [2, 3], label: '本页目录' },
    docFooter: { prev: '上一页', next: '下一页' },
    lastUpdated: { text: '最后更新' },
    darkModeSwitchLabel: '外观',
    lightModeSwitchTitle: '切换到浅色模式',
    darkModeSwitchTitle: '切换到深色模式',
    sidebarMenuLabel: '菜单',
    returnToTopLabel: '回到顶部',
    langMenuLabel: '语言',
    notFound: { title: '页面不存在', quote: '这个页面可能还没写，或者链接已经变了。', linkText: '回到首页' },
    search: {
      provider: 'local',
      options: {
        detailedView: true,
        translations: {
          button: { buttonText: '搜索', buttonAriaLabel: '搜索' },
          modal: {
            displayDetails: '显示详细列表',
            resetButtonTitle: '清除',
            backButtonTitle: '关闭',
            noResultsText: '没有找到结果',
            footer: { selectText: '选择', navigateText: '切换', closeText: '关闭' },
          },
        },
        miniSearch: {
          options: {
            // 中文按单字 + 双字切分，英文标识符额外按驼峰拆分，这样“霸体”“setSteel”“steel”都能搜到。
            // 注意：此函数会被序列化到浏览器端，不能引用外部变量。
            tokenize: (text: string) => {
              const out: string[] = []
              const parts = text.split(/[^\p{L}\p{N}_$]+/u)
              for (const part of parts) {
                if (!part) continue
                const runs = part.match(/[㐀-鿿豈-﫿]+|[^㐀-鿿豈-﫿]+/g) || []
                for (const run of runs) {
                  if (/[㐀-鿿豈-﫿]/.test(run)) {
                    for (let i = 0; i < run.length; i++) {
                      out.push(run[i])
                      if (i + 1 < run.length) out.push(run.slice(i, i + 2))
                    }
                  } else {
                    out.push(run)
                    const sub = run.replace(/^\$+/, '').split(/_+|(?<=[a-z0-9])(?=[A-Z])/).filter(Boolean)
                    if (sub.length > 1) out.push(...sub)
                    if (run.startsWith('$')) out.push(run.slice(1))
                  }
                }
              }
              return out
            },
          },
          searchOptions: {
            combineWith: 'AND',
            fuzzy: 0.1,
            prefix: true,
            boost: { title: 4, text: 2, titles: 1 },
          },
        },
      },
    },
  },
})
