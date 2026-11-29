# 攻击物 addAttacker

```as3
parent.$mc_ctrler.addAttacker(mcName:String, params:Object = null):void
```

把人物元件里实例名为 `mcName` 的子元件变成一个“攻击物”（[FighterAttacker](/api/3.3/net.play5d.game.bvn.fighter/FighterAttacker)）。和飞行道具不同，攻击物有自己的时间轴控制器 [FighterAttackerCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterAttackerCtrler)，适合做召唤物、地刺、追踪攻击。

## 接收控制器

攻击物元件里需要定义 `setAttackerCtrler`，引擎创建攻击物时会调用它：

```as3
var $attacker_ctrler;
function setAttackerCtrler(v) {
    $attacker_ctrler = v;
}
```

之后在攻击物元件里用 `$attacker_ctrler.xxx()` 控制自己，用 `$attacker_ctrler.owner_mc_ctrler`、`$attacker_ctrler.owner_fighter_ctrler` 访问主人。

## params

以下字段来自 3.3 `FighterAttacker.as`。

| 字段 | 写法 | 说明 |
|---|---|---|
| `x` / `y` | 数字或对象 | 起始位置偏移。对象写法见下 |
| `applyG` | Boolean | 是否受重力 |

`x`、`y` 的对象写法：

| 字段 | 说明 |
|---|---|
| `offset` | 位置偏移 |
| `moveToTarget` | 为 true 时出现在对手的位置 |
| `followTarget` | 为 true 时持续跟随对手 |
| `range` | `[最小, 最大]`，限制相对主人的范围 |

## 示例

```as3
// 在对手脚下生成，不受重力
parent.$mc_ctrler.addAttacker("dc_atm", {x:{moveToTarget:true}, applyG:false});
```

取得已生成的攻击物：`parent.$mc_ctrler.getAttacker("名字")`，返回它的 FighterAttackerCtrler。
