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
- `references/`：3.3 反编译源码和旧资料，仅供参考，不参与生成。

注释写法见站内“如何编写 API 注释”页面（docs/guide/contributing.md）。
