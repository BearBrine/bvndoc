# 操作与术语对照

人物作者、玩家和源码对同一个操作往往有不同叫法。下表把它们对应起来：**操作 id** 是源码里的名字（[FighterAction](/api/3.3/net.play5d.game.bvn.fighter/FighterAction) 的字段、[IFighterActionCtrl](/api/3.3/net.play5d.game.bvn.interfaces/IFighterActionCtrl) 的方法），**默认帧标签** 是对应 `setXxx()` 纽带方法的默认参数。

按键按 PC 默认键位：W 上、S 下、A/D 左右、J 攻击、K 跳、L 瞬步、U 技能、I 必杀、O 特殊（辅助 / 灵替）。

| 操作 id | 常用叫法 | 按键 | 默认帧标签 | 纽带方法 |
|---|---|---|---|---|
| `moveLeft` / `moveRight` | 移动、走（控距） | A / D | 走 | `setMove()` |
| `defense` | 防御 | S | 防御 | `setDefense()` |
| `jump` | 跳 | K | 跳 | `setJump()` |
| `dash` | 瞬步 | L | 瞬步 | `setDash()` |
| `attack` | 普攻、平 A、砍 | J | 砍1 | `setAttack()` |
| `skill1` | 下砍 | S + J | 砍技1 | `setSkill1()` |
| `skill2` | 上砍 | W + J | 砍技2 | `setSkill2()` |
| `attackAIR` | 跳砍、空中普攻 | 空中 J | 跳砍 | `setAttackAIR()` |
| `zhao1` | 技能 | U | 招1 | `setZhao1()` |
| `zhao2` | 下技能 | S + U | 招2 | `setZhao2()` |
| `zhao3` | 上技能 | W + U | 招3 | `setZhao3()` |
| `skillAIR` | 空中技能 | 空中 U | 跳招 | `setSkillAIR()` |
| `bisha` | 必杀、大招 | I | 必杀 | `setBisha()` |
| `bishaUP` | 上必杀 | W + I | 上必杀 | `setBishaUP()` |
| `bishaSUPER` | 超必杀 | S + I | 超必杀 | `setBishaSUPER()` |
| `bishaAIR` | 空中必杀 | 空中 I | 空中必杀 | `setBishaAIR()` |
| `catch1` | J 投、普攻投 | 贴身 A/D + J | 摔1 | `setCatch1()` |
| `catch2` | U 投、技能投 | 贴身 A/D + U | 摔2 | `setCatch2()` |
| `specailSkill` | 灵替：灵爆、替身，耗气脱离受击状态 | 被打时 O（可在设置里改为 W + O） | — | 由引擎处理 |
| `assist` | 辅助、召唤援助 | O | — | 由引擎处理 |
| `ghostStep` | 幽步：耗气强制取消 | 地面 S + L | 走 | 由引擎处理 |
| `ghostJump` | 幽腾：耗气强制取消并上移一段 | W + L | 跳 | 由引擎处理 |
| `ghostJumpDown` | 幽坠：耗气强制取消并下移一段 | 空中 S + L | 落 | 由引擎处理 |

::: tip 源码里的拼写
3.3 源码里有几处拼写和直觉不同，搜索或调用时要按源码写：

- 灵替的方法名是 `specailSkill`（不是 specialSkill）；
- `IFighterActionCtrl` 里左右移动是 `moveLEFT()` / `moveRIGHT()`，`FighterAction` 的字段则是 `moveLeft` / `moveRight`；
- 投技的默认帧标签在 3.3 是 `摔1` / `摔2`，部分改版或资料里写作 `抓1` / `抓2`。
:::

`ghostStep` 和 `ghostJumpDown` 都是 S + L：在地面触发幽步，在空中触发幽坠。`assist` 和 `specailSkill` 也共用 O 键，被打时触发灵替，其他时候召唤辅助。

纽带方法的详细说明见 [纽带（出招窗口）](./actions)。

## 其他常用术语

| 术语 | 含义 |
|---|---|
| 纽带 | `setXxx()` 打开的出招窗口：从这一帧起按对应按键会跳到指定帧 |
| 霸体 / 白霸 / 金霸 | `setSteelBody(true)` 普通霸体，`setSteelBody(true, true)` 超级霸体 |
| 万解 / 变身 | `doWanKai()` 切换到主时间轴另一帧的形态 |
| 当身 | `setHurtAction()`：被打时跳到反击动作 |
| 攻击框 / atm | 人物元件里实例名含 `atm` 的判定框，对应 `defineAction` 的 id |
| 受击框 / bdmn | 实例名为 `bdmn` 的身体判定框 |

还缺少的社区常用名词，欢迎补充。
