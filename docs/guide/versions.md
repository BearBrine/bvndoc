# 版本说明

| 版本 | 包名 | 本文档状态 |
|---|---|---|
| **3.3** | `net.play5d.game.bvn` | 主要版本，API 参考已生成 |
| 3.4 | OpenBVN 开源工程为 `net.play5d.game.obvn` | 待补充 |
| 3.5 | `net.play5d.game.bvn` | 待补充 |
| 3.6 | `net.play5d.game.bvn` | 待补充 |
| 3.7 | — | 待补充 |

3.3 是大部分改版和人物作者使用的版本。OpenBVN 3.4 是官方放出的开源测试工程，用户较少，写法和 3.3 有区别，**不能当作 3.3 的依据**。

## 已知差异

3.3 一列已对照 3.3 反编译源码。OpenBVN 3.4 一列取自之前基于开源工程整理的初版资料，还没有逐条对照源码。

| 项目 | 3.3 | OpenBVN 3.4（待核对） |
|---|---|---|
| 人物 SWF 接收控制器 | 主时间轴定义 `setFighterCtrler`、`setEffectCtrler`、`setFighterMcCtrler` 三个函数 | 主时间轴定义一个 `initFighter(param)` |
| 特效控制器类名 | `FighterEffectCtrl` | `FighterEffectCtrler` |
| `FighterMcCtrler.getActionCtrler()` | 不可用（3.5 起） | — |

## 版本标注

API 页面里的成员如果带有 <Badge type="warning" text="3.5 起" /> 这样的标记，表示该成员从这个版本才开始有，3.3 人物不要使用。标记来自注释里的 `@since`，写法见 [如何编写 API 注释](./contributing#版本标注)。
