# 纽带（出招窗口）

“纽带”是社区对 `$mc_ctrler.setXxx()` 这一类方法的叫法。调用 `setAttack("砍2")` 的意思是：**从这一帧起，玩家按下攻击键就跳到 `砍2` 帧**。一个动作里可以同时打开多个纽带，做出取消和连段。

输入如何被检查、哪些操作另走特殊分支，见[输入与取消窗口](/mechanics/input)。

## 打开和关闭

| 方法 | 作用 |
|---|---|
| [idle()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#idle) | 回到站立，清空纽带后重新开放全部地面纽带，关闭霸体、残影、震屏，恢复重力和碰撞。人在空中时会转为下落。几乎每个动作的最后一帧都调用它 |
| [endAct()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#endAct) | 清空所有纽带，状态变为 `FREEZE`（40），关闭霸体和吸附。用在出招之后、收招之前 |
| [setAllAct()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#setAllAct) | 开放全部地面纽带 |
| [setAirAllAct()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#setAirAllAct) | 开放全部空中纽带，包括空中移动 |
| [getAction()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#getAction) | 取得 [FighterAction](/api/3.3/net.play5d.game.bvn.fighter/FighterAction)，可以单独删掉某个纽带，例如 `getAction().attack = null` |

## 纽带一览

按键按 PC 默认键位写（W 上、S 下、A/D 左右、J 攻击、K 跳、L 瞬步、U 技能、I 必杀），玩家可以改键。

| 方法 | 默认帧 | 输入 |
|---|---|---|
| `setAttack(action)` | 砍1 | J |
| `setSkill1(action)` | 砍技1 | S + J |
| `setSkill2(action)` | 砍技2 | W + J |
| `setZhao1(action)` | 招1 | U |
| `setZhao2(action)` | 招2 | S + U |
| `setZhao3(action)` | 招3 | W + U |
| `setCatch1(action)` / `setCatch2(action)` | 摔1 / 摔2 | 贴身时 A/D + J / A/D + U |
| `setBisha(action, qi)` | 必杀，耗气 100 | I |
| `setBishaUP(action, qi)` | 上必杀，耗气 100 | W + I |
| `setBishaSUPER(action, qi)` | 超必杀，耗气 300 | S + I |
| `setAttackAIR(action)` | 跳砍 | 空中 J |
| `setSkillAIR(action)` | 跳招 | 空中 U |
| `setBishaAIR(action, qi)` | 空中必杀，耗气 100 | 空中 I |
| `setDash(action)` | 瞬步 | L |
| `setJump(action)` | 跳 | K |
| `setJumpDown(action)` | 落 | 空中下落 |
| `setMove()` / `setMoveLeft()` / `setMoveRight()` | 走 | A / D |
| `setDefense()` | 防御 | S |
| `setAirMove(v)` | — | 空中左右移动开关 |

## 其他跳帧方式

| 方法 | 作用 |
|---|---|
| [setTouchFloor(action, breakAct)](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#setTouchFloor) | 落地时跳到 `action`（默认 `落地`）。`breakAct` 为 true 时落地会打断当前动作 |
| [setHitTarget(checker, action)](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#setHitTarget) | 实例名为 `checker` 的检测框碰到对手身体时跳到 `action` |
| [justHitToPlay(hitid, frame, noIdle, inCludeDefense)](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#justHitToPlay) | 对手正被 `hitid` 命中就跳到 `frame`；没命中且第三个参数为 true 时调用 `idle()` |
| [setHurtAction(action)](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#setHurtAction) | 当身（防反）：被打时跳到 `action`，状态变为 `HURT_ACT_ING`（16） |

::: tip justHitToPlay 的第三个参数
源码里参数名是 `noIdle`，但实际行为是 **为 true 时没命中就 idle()**，和名字相反，以行为为准。
:::

## 典型的普攻三段

```as3
// 砍1 出招帧
parent.$mc_ctrler.movePercent(0.3);
parent.$effect_ctrler.playSoundHit1();

// 砍1 取消窗口
parent.$mc_ctrler.setAttack("砍2");   // 继续按 J 接砍2
parent.$mc_ctrler.setSkill1();        // 或者取消成砍技1

// 砍1 最后一帧
parent.$mc_ctrler.idle();
```
