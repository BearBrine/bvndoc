# 动作与时间轴

适用原版 BVN 3.3。源码见 `fighter/FighterMain.as`、`fighter/FighterMC.as`、`fighter/FighterActionState.as` 和 `fighter/ctrler/FighterMcCtrler.as`。材料见《BVN 3.x 游戏机制知识整理》§2、§5。

## 四种状态分别回答什么

**源码确认**：标准人物把多个动作区段放在同一动作影片剪辑中。帧脚本可改变移动、判定和[取消窗口](./input)。不同读取入口的更新时点如下。

| 问题 | 读取入口 | 更新规则 |
| --- | --- | --- |
| 当前属于哪类状态？ | [actionState](/api/3.3/net.play5d.game.bvn.fighter/FighterMain#actionState) | 例如 10 攻击、11 技能、12 必杀、20 防御。多个动作共用状态，见[常量速查](/guide/constants) |
| 控制器记录了哪次动作？ | [getCurAction()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler#getCurAction) | doAction 写入动作名，空中记录优先。idle、普通跳跃、空中跳跃和 doHurt 有清空路径。受击反制和范围触发也能调用 doAction |
| 最近一次跳去了哪里？ | [currentFrameName](/api/3.3/net.play5d.game.bvn.fighter/FighterMC#currentFrameName) | goFrame 写入的目标名。gotoAndPlay、gotoAndStop、loop 都走这里 |
| 时间轴现在在哪一帧？ | [getCurrentFrame()](/api/3.3/net.play5d.game.bvn.fighter/FighterMC#getCurrentFrame) | 直接读取内部 MovieClip.currentFrame |

例如，假设 doAction 进入「砍1」，帧脚本又调用 gotoAndPlay 跳到「追击」。若没有其他写入，动作记录仍为「砍1」，跳转名为「追击」。随后自然播放跨过另一个标签，两项记录都可能不变。

## 帧号与计数

**与材料的差异**：材料将实际帧位置和标签一起列为难以读取。3.3 可以先检查 `FighterMain.getMC()` 是否为空，再对返回的 FighterMC 调用 `getCurrentFrame()` 取得帧号。`getCurrentFrameCount()` 在 goFrame 时清零，在动画更新中递增，即使主时间轴停止步进也能增加。

**待验证**：包装对象没有直接返回内部实际标签的同名接口。BaseGameSprite.mc 返回外层显示剪辑，内部动作剪辑由初始化传入。材料提到常见子实例名为 mc，作者可改变布局。参见[人物 SWF 结构](/guide/fighter-swf)和[帧标签](/guide/frame-labels)。

**开发经验**：部分人物对收招状态的设置较随意。即使观察到 FREEZE，也要结合仍在场的攻击物、可用纽带和后续帧代码判断何时能行动。
