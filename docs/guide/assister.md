# 辅助

辅助 SWF 的主时间轴需要定义 `setAssistCtrler`，引擎加载辅助时会调用它并传入 [AssisiterCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/AssisiterCtrler)。没有定义会报错 `初始化失败，SWF未定义setAssistCtrler()`。

::: tip 类名拼写
3.3 源码里这个类就叫 `AssisiterCtrler`（多了一个 i），搜索时注意。
:::

```as3
stop();

var $assisterCtrler;

function setAssistCtrler(v) {
    $assisterCtrler = v;
    $assisterCtrler.defineAction("atm1", {power:50, hitType:11, hitx:0, hity:0, hurtTime:1750, hurtType:0, isBreakDef:false});
}
```

## 常用方法

| 方法 | 作用 |
|---|---|
| `defineAction(id, obj)` | 定义辅助的攻击判定，参数同 [defineAction](./define-action) |
| `effect` | 特效控制器，用法同 `$effect_ctrler` |
| `endAct()` | 结束攻击判定 |
| `finish(showEffect)` | 辅助退场 |
| `move(x, y)` / `damping(x, y)` | 设置速度 / 阻力 |
| `moveToTarget(x, y, setDirect)` | 瞬移到对手位置 |
| `setDirectToTarget()` | 面向对手 |
| `setApplyG(v)` | 是否受重力 |
| `setTouchFloor(frame)` | 落地时跳帧 |
| `setHitTarget(checker, action)` | 检测框碰到对手就跳帧 |
| `justHit(hitId, playFrame, includeDefense)` | 是否命中，可同时跳帧 |
| `checkHitOwner(mcName)` | 检测框是否碰到己方，用于给队友加效果 |
| `fire(mcName, params)` / `addAttacker(mcName, params)` | 发射飞行道具 / 生成攻击物 |
| `getOwner()` / `getTarget()` / `getSelf()` | 主人 / 对手 / 辅助自身 |
| `owner_mc_ctrler` / `owner_fighter_ctrler` | 主人的控制器 |

完整列表见 [AssisiterCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/AssisiterCtrler)。
