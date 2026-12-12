# 攻击定义 defineAction

```as3
$fighter_ctrler.defineAction(id:String, obj:Object):void
```

第二个参数会逐个字段写入一个新的 [HitVO](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO)，`id` 用来匹配攻击框的实例名（规则见 [元件实例名约定](./naming)）。同一个 id 再次定义会覆盖前一次。

区分已定义的攻击、当前攻击框和受击记录，见[判定与运行时信息](/mechanics/hits)。

## 参数

以下字段和默认值来自 3.3 `HitVO.as`。

| 字段 | 类型 | 默认 | 说明 |
|---|---|---|---|
| `power` | Number | `0` | 攻击力 |
| `hitType` | int | `1` | 打击类型，决定打击特效、音效和是否重击，见下表 |
| `hitx` | Number | `0` | 命中后对手获得的 x 方向速度（按攻击方朝向） |
| `hity` | Number | `0` | 命中后对手获得的 y 方向速度（负数向上） |
| `hurtTime` | Number | `300` | 硬直时间（毫秒）。`hitType` 为 1 时如果填得更小，会被提到 100 |
| `hurtType` | int | `0` | `0` 普通受击（播 `被打`），`1` 击飞（播 `击飞` 流程） |
| `isBreakDef` | Boolean | `false` | 是否破防 |
| `checkDirect` | Boolean | `true` | 是否按朝向判定，具体影响待确认 |
| `powerRate` | Number | `1` | 攻击力倍率，一般由引擎设置 |

::: warning 3.3 没有的字段
OpenBVN 3.4 的 HitVO 多了 `isReal`、`isApplyG` 等字段。3.3 的 HitVO 没有这些字段，写了也不会生效。
:::

## hitType 打击类型

来自 [HitType](/api/3.3/net.play5d.game.bvn.data/HitType)。

| 值 | 常量 | 含义 |
|---|---|---|
| 1 | `KAN` | 砍 |
| 2 | `DA` | 打 |
| 3 | `DA_HEAVY` | 打（重击） |
| 4 | `MAGIC` | 魔法 |
| 5 | `MAGIC_HEAVY` | 魔法（重击） |
| 6 | `KAN_HEAVY` | 砍（重击） |
| 7 | `FIRE` | 火 |
| 8 | `ICE` | 冰 |
| 9 | `ELECTRIC` | 电 |
| 10 | `STONE` | 石化 |
| 11 | `CATCH` | 抓 |

当 `hitType` 为 11 并且 `isBreakDef` 为 true 时，视为近身摔技（[HitVO.isCatch()](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO#isCatch)），直接破防。

## 示例

```as3
// 普攻
$fighter_ctrler.defineAction("k1", {power:40, hitType:1, hitx:3, hity:0, hurtTime:300, hurtType:0, isBreakDef:false});
// 击飞的必杀
$fighter_ctrler.defineAction("bs", {power:230, hitType:5, hitx:10, hity:-5, hurtTime:0, hurtType:1, isBreakDef:false});
// 摔
$fighter_ctrler.defineAction("sh1", {power:60, hitType:11, hitx:0, hity:0, hurtTime:1000, hurtType:0, isBreakDef:true});
```

定义之后还可以在战斗中修改这些数据，见 [动态调整攻击数据](./dynamic-hitvo)。
