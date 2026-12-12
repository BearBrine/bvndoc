# BVN API 文档

死神vs火影（BVN）人物制作 AS3 API 文档站，基于 VitePress。以 3.3 为主，预留 3.4–3.7 版本位置。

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
