# 元件实例名约定

引擎靠实例名识别人物元件里的特殊子元件。以下规则来自 3.3 源码 `FighterMC.as`、`FighterHitModel.as`、`FighterHitRange.as`。

| 实例名 | 作用 |
|---|---|
| `bdmn` | 受击框（身体判定）。引擎取它的边界矩形作为被打区域。 |
| `<id>atm` 或 `<id>` | 攻击框。引擎先找和实例名完全相同的 `defineAction` id，找不到再把实例名里的 `atm` 去掉后查找。例如 `k1atm` 对应 `defineAction("k1", …)`。 |
| `AImain` | AI 攻击范围元件，详见下文。 |
| 任意名（如 `kj1_chkm`） | 检测框，配合 `setHitTarget("kj1_chkm", "砍技1_CHK")`。`_chkm` 是社区习惯，引擎不要求。 |
| 飞行道具 / 攻击物元件 | 放在人物元件里，用 `fire("名字")` 或 `addAttacker("名字")` 发射，引擎会用同样的规则（先全名，再去掉 `atm`）找对应的攻击定义。 |

## 攻击 id 的前缀

[HitVO.isBisha()](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO#isBisha) 只要 id 中含 `bs`（`sbs`、`cbs`、`kbs` 也都含 `bs`）就算必杀伤害。所以普通招式的 id 不要包含 `bs` 这两个字母。

社区常见前缀：`k` 普攻、`tk` 跳砍、`tz` 跳招、`kj` 砍技、`zh` 招、`bs` 必杀、`sbs` 上必杀、`cbs` 超必杀、`kbs` 空中必杀、`sh` 摔。除了 `bs` 以外，这些前缀都只是习惯。

## AImain：AI 攻击范围

人物元件里放一个实例名为 `AImain` 的元件，它的 **第 2 帧** 里放下列实例名的范围框。引擎载入时读取这些框的范围，AI 用来判断什么距离出什么招，读完后把 `AImain` 隐藏。

| 实例名 | 招式 |
|---|---|
| `kanmian` | 普攻 |
| `tkanmian` | 跳砍 |
| `tzmian` | 跳招 |
| `kj1mian` / `kj2mian` | 砍技1 / 砍技2 |
| `zh1mian` / `zh2mian` / `zh3mian` | 招1 / 招2 / 招3 |
| `bsmian` | 必杀 |
| `sbsmian` | 上必杀 |
| `cbsmian` | 超必杀 |
| `kbsmian` | 空中必杀 |

常量定义见 [FighterHitRange](/api/3.3/net.play5d.game.bvn.fighter/FighterHitRange)。
