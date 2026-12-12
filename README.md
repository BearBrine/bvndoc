# BVN API 文档

死神vs火影（BVN）人物制作 AS3 API 文档站，基于 VitePress。以 3.3 为主，预留 3.4–3.7 版本位置。

本项目是非官方社区文档。使用前请参阅[许可与署名](#许可与署名)和[第三方声明](./NOTICE.md)。

## 本地开发

```bash
npm install
npm run dev      # 本地预览 http://localhost:5173
npm run build    # 构建静态站点到 docs/.vitepress/dist
```

- `api-src/<版本>/`：去掉函数体的 .as 存根，在里面写 ASDoc 注释；`_meta.json` 设置常用类和包说明。
- `scripts/gen-api.mjs`：把存根生成为 `docs/api/<版本>/` 下的页面（`npm run gen`）。
- `docs/guide/`：手写指南。
- `docs/mechanics/`：跨接口机制。新增页面时在 `docs/.vitepress/config.mts` 注册侧栏，标明版本、源码位置和证据类别。
- `research/`：未验证的实验记录，不参与站点构建。
- `references/`：3.3 反编译源码和旧资料，仅供参考，不参与生成。

## 双站部署

两边都从仓库根目录运行 `npm run build`，各自构建，不能直接共用同一份 dist。VitePress、API 链接和 AI 索引都通过 `scripts/site.mjs` 选择 `site.config.json` 中对应的配置。

| 环境 | 站点 | 构建配置 |
| --- | --- | --- |
| GitHub Pages 和默认本地构建 | https://bearbrine.github.io/bvndoc/ | 顶层 origin 和 base，保留现有 GitHub Actions |
| Cloudflare Workers Builds | https://bvndoc.bearherobrine.workers.dev/ | 系统变量 WORKERS_CI=1 自动选用 workers 配置 |

Workers Builds 设置构建命令为 `npm run build`，部署命令为 `npx wrangler deploy`。`wrangler.jsonc` 将 `docs/.vitepress/dist` 作为静态资源根目录。使用其他构建平台或手动上传时，需在**构建阶段**设置 `WORKERS_CI=1`，仅设置运行时变量不会改变已生成的 HTML。

本地 PowerShell 验证 Workers 构建可在单独的终端运行以下命令。预览也需要同一环境变量。切换回 Pages 时在新终端重新构建。

```powershell
$env:WORKERS_CI = '1'
npm run build
npm run preview
```

注释写法见站内“如何编写 API 注释”页面（docs/guide/contributing.md）。

## AI 文本入口

`npm run gen` 先生成 API 页面，再由 `scripts/gen-llms.mjs` 生成以下 UTF-8 文件。`npm run dev` 和 `npm run build` 启动时都会执行这一步。开发服务器运行期间修改内容后，可重新运行 `npm run gen` 刷新文本。

| 站点根目录下的文件 | 内容 |
| --- | --- |
| llms.txt | 机制、指南和各版本类与接口的页面索引 |
| llms-mechanics.txt | 机制 Markdown 合集，含版本、来源与不确定性说明 |
| llms-api.txt | 各版本类与接口的签名、注释、示例和存根来源 |

生成物位于 `docs/public/`，构建时复制到 `docs/.vitepress/dist/`。不要直接编辑生成物。更换部署地址时同步更新 `site.config.json` 的 origin 和 base。直接运行 `node scripts/gen-api.mjs` 仅生成 API，不会更新文本合集。

## 许可与署名

© 2026 BearBrine 与 BVNDoc 贡献者。按内容分别授权，同一文件中也可能同时包含代码、文档和第三方内容。

| 原创内容 | 许可 | 复用时应保留的信息 |
| --- | --- | --- |
| 网站代码、生成工具、原创示例代码（含文档中的示例） | [MIT](./LICENSE-MIT) | 分发副本或实质性部分时附上版权声明和 MIT 许可声明 |
| API 注释中的原创说明、制作指南、游戏机制文档 | [CC BY 4.0](./LICENSE-CC-BY-4.0) · [协议说明](https://creativecommons.org/licenses/by/4.0/deed.zh-hans) | 分享时注明作者、原文和许可链接，保留已有声明和修改记录，标明自己的改动 |

文档署名示例（请按实际页面和改动调整）：

> 《游戏刻与更新顺序》，© 2026 BearBrine 与 BVNDoc 贡献者，来自 [BVNDoc 原文](https://bearbrine.github.io/bvndoc/mechanics/update)，采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。本次改动为节选并调整段落顺序。

AI 文本合集沿用各部分的原许可，复用时请保留来源。原版游戏、反编译实现、接口存根中的第三方内容、第三方代码及素材不在上述授权范围内，详见 [NOTICE.md](./NOTICE.md)。
