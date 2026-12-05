# 如何编写 API 注释

API 参考页面由脚本从 `api-src/<版本>/` 下的 `.as` 文件生成。这些文件是去掉函数体的类存根，你只需要在声明上方写注释，不用写代码，也不需要安装 AIR SDK 或 Java。

## 工作流程

```bash
npm install          # 第一次使用时安装依赖
npm run gen          # 根据 api-src 重新生成 API 页面
npm run dev          # 本地预览，修改指南页面会实时刷新
npm run build        # 生成静态网站到 docs/.vitepress/dist
```

`npm run dev` 和 `npm run build` 会先自动执行一次 `npm run gen`。

## 注释格式

和 asdoc 一样，写在声明上方的 `/** */` 里：

```as3
/**
 * 【常用】开关人物霸体.
 *
 * <p>霸体期间被打不会硬直。</p>
 *
 * @param v 是开启还是关闭霸体。false 为关闭，true 为开启。
 * @param isSuper 开启霸体的前提下是白霸还是金霸。false 为白霸，true 为金霸。
 *
 * @see #endAct()
 * @see FighterEffectCtrl#startGlow()
 *
 * @example 开启金霸
 * <listing version="3.0">
 * parent.$mc_ctrler.setSteelBody(true, true);
 * </listing>
 */
public function setSteelBody(v:Boolean, isSuper:Boolean = false) : void {}
```

- **第一句** 会作为汇总表里的简介，以 `.` 或 `。` 结尾。
- 开头写 `【常用】` 会在页面上显示“常用”标记，并能在“全部类与成员”里用“只看常用”筛出来。
- 正文可以用 `<p>`、`<b>`、`<code>`、`<ul><li>` 等 HTML 标签。
- 正文里出现的类名（如 `FighterMain`、`FighterMain.idle()`）会自动变成链接。

## 代码示例的写法

代码行可以和注释其他行一样带 ` * ` 前缀，星号后面的缩进会原样保留。一个 `@example` 里可以放多段代码，每段前面写一行标题：

```as3
/**
 * @example
 * 单独移除普攻（J）纽带
 * <listing version="3.0">
 * parent.$mc_ctrler.getAction().attack = null;
 * </listing>
 *
 * 获取到变量中
 * <listing version="3.0">
 * var action = parent.$mc_ctrler.getAction();
 * if (action.attack) {
 *     action.attack = null;
 * }
 * </listing>
 */
```

也可以用 Markdown 代码块代替 `<listing>`，不写语言时默认按 AS3 高亮：

````as3
/**
 * @example 开启金霸
 * ```
 * parent.$mc_ctrler.setSteelBody(true, true);
 * ```
 */
````

`<listing>` 写法和 asdoc 兼容；Markdown 写法更短，但 asdoc 不认识。以前那种代码顶格写、不带星号的旧写法也仍然能识别，运行 `python scripts/tools/tidy-listing.py` 可以把它们统一整理成带星号的写法。

## 支持的标签

| 标签 | 说明 |
|---|---|
| `@param 参数名 说明` | 参数说明。也可以省略参数名，按顺序对应 |
| `@return 说明` | 返回值说明 |
| `@example 标题` | 示例，代码放在 `<listing>` 里，可以写多个 |
| `@see 类名`、`@see 类名#成员`、`@see #成员` | 另请参阅链接，后面可以加显示文字 |
| `@since 版本` | 从哪个版本开始有，显示为版本标记 |
| `@default 值` | 属性的默认值 |
| `@deprecated 说明` | 已废弃 |
| `@throws 说明` | 可能抛出的错误 |
| `@private` / `@internal` | 不在文档里显示 |

## 版本标注

如果某个成员只在新版本里有，写 `@since BVN 3.5`，页面上会显示 <Badge type="warning" text="3.5 起" />。

以后要给其他版本建文档，把那个版本的类存根放到 `api-src/3.5/` 这样的目录，再运行 `npm run gen` 即可。

## 首页常用类和包说明

`api-src/<版本>/_meta.json` 里可以设置：

- `featured`：版本首页和侧边栏“人物制作常用”里的类，以及它在人物脚本里的变量名（如 `$mc_ctrler`）。
- `packages`：每个包的中文说明。

## 指南页面

`docs/guide/` 下是手写的 Markdown 页面，直接编辑即可。侧边栏在 `docs/.vitepress/config.mts` 的 `guideSidebar` 里。
