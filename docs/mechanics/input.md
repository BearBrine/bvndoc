# 输入与取消窗口

适用原版 BVN 3.3。源码见 `interfaces/IFighterActionCtrl.as`、`fighter/FighterAction.as`、`fighter/FighterMain.as`、`fighter/ctrler/FighterMcCtrler.as`。材料见《BVN 3.x 游戏机制知识整理》§3。

## 从输入到动作

**源码确认**：通过 [FighterMain.setActionCtrl](/api/3.3/net.play5d.game.bvn.fighter/FighterMain#setActionCtrl) 安装 [IFighterActionCtrl](/api/3.3/net.play5d.game.bvn.interfaces/IFighterActionCtrl) 实现时，人物控制器须已存在。接口通过 attack、jump 等布尔查询提供操作意图。换成人机后，标准动作仍由人物逻辑选择。

以地面普攻为例，可沿以下路径排查：

1. `FighterMcCtrler.render` 在幽步进行中直接返回。通常先更新 FighterAction，再调用输入控制器的 render。被击飞、受击、防御受击各有提前返回的分支。
2. 进入 `renderFloorAction` 后，控制器缺失或 enabled() 为假会退出。空中另走 `renderAirAction`，不能照搬地面顺序。
3. 地面依次检查辅助、抓取、必杀、技能等。检查到 `_action.attack && _actionCtrler.attack()` 时，两项都成立就调用 doAttack。必杀还要通过 doBisha 的 useQi 检查。
4. `doAction` 记录动作名并调用 clearAction。后面的判断读到的是变化后的表。这里是一串独立的 if，不能按“第一个按键必定胜出”预测结果。

**与材料的差异**：普通攻击分支没有统一的额外等待步骤，但这不保证任意输入都能立即执行。控制器更新也可能被跳过。

## 为什么无法一次读出全部纽带

[getAction()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#getAction) 返回当前可变对象。普通动作字段为 null 时没有目标，非空字符串给出跳转目标。必杀还配有 bishaQi 等耗气字段。帧脚本可以在同一动作中途开放或关闭窗口。只采样一次无法得知未来的开放条件。设置方法见[纽带指南](/guide/actions)。

## 特殊操作也有条件

**源码确认**：材料中的“随时触发”需要限定分支。以下仅列所查入口，数值为引擎内部单位。

- **幽步**。地面分支在普通操作检查之后调用 allowGhostStep，排除状态 12、13、50。ghostStep 输入进入 startGhostStep 时要求气至少 60，且 hasEnergy(80, true) 通过。未过载时允许能量不足。随后调用 useQi(60) 和 useEnergy(80)。
- **替身与灵爆**。存活人物在普通受击分支进入 renderHurtBreak。要求 `specailSkill()`（原接口拼写）、能量至少 50、气至少 100。末次攻击是必杀、本次受击列表含破防攻击或 currentHurtDamage() 大于 210 都会退出。通过后调用 useQi(100) 和 useEnergy(100)，检查值和调用值不同。comicType 为 1 时调用 replaceSkill，否则调用 energyExplode。击飞分支在此之前已返回。

**开发经验**：直接读取按键的自定义帧代码可能绕过标准控制器。接入人机后仍需按人物核对这些分支。仅靠[动作记录](./timeline)也无法可靠识别所有特殊操作。
