# 人物 SWF 结构

本页按 3.3 源码里 `FighterMain.initlize()` 和 `FighterCtrler.initFighter()` 的调用顺序来讲人物 SWF 要准备什么。

## 加载流程

游戏加载人物 SWF 后，按下面的顺序调用主时间轴上的函数：

1. 调用 `setFighterCtrler(ctrler)`，传入 [FighterCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler)。没有定义会报错 `初始化失败，SWF未定义setFighterCtrler()`。
2. 调用 `setEffectCtrler(ctrler)`，传入 [FighterEffectCtrl](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterEffectCtrl)。没有定义会报错 `初始化效果接口失败，SWF未定义setEffectCtrler()`。
3. 调用 `setFighterMcCtrler(ctrler)`，传入 [FighterMcCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler)。没有定义会报错 `初始化效果接口失败，SWF未定义setFighterMcCtrler()`。
4. 主时间轴 `gotoAndStop(2)`。如果人物配置里写了 `startFrame`，则跳到 `startFrame + 1`。

::: tip 和 3.4 的区别
OpenBVN 3.4 改成了只调用一个 `initFighter(param)`。3.3 人物必须分别定义上面三个函数。
:::

## 主时间轴第 1 帧：接收控制器

```as3
stop();

var $fighter_ctrler;
var $effect_ctrler;
var $mc_ctrler;

function setFighterCtrler(v) {
    $fighter_ctrler = v;
}
function setEffectCtrler(v) {
    $effect_ctrler = v;
}
function setFighterMcCtrler(v) {
    $mc_ctrler = v;
}
```

变量名 `$fighter_ctrler`、`$effect_ctrler`、`$mc_ctrler` 是社区惯例，引擎并不检查变量名。只要人物元件里访问的名字和这里一致就行。

## 主时间轴第 2 帧：定义招式和属性

跳到第 2 帧后，在这一帧里定义攻击判定、必杀头像、音效和基础属性，最后用人物元件初始化：

```as3
// 攻击判定：id 对应人物元件里实例名为 id 或 id + "atm" 的攻击框
$fighter_ctrler.defineAction("k1", {power:40, hitType:1, hitx:3, hity:0, hurtTime:300, hurtType:0, isBreakDef:false});
$fighter_ctrler.defineAction("bs", {power:230, hitType:5, hitx:10, hity:0, hurtTime:0, hurtType:1, isBreakDef:false});

// 必杀头像（库里导出为类的元件）
$fighter_ctrler.defineBishaFace("必杀1", bs1face);

// 音效（库里导出为类的声音）
$fighter_ctrler.defineHurtSound(snd_hurt1, snd_hurt2);
$fighter_ctrler.defineHurtFlySound(snd_hurt3);
$fighter_ctrler.defineDieSound(snd_die);

// 基础属性
$fighter_ctrler.speed = 6;
$fighter_ctrler.jumpPower = 15;
$fighter_ctrler.heavy = 3;
$fighter_ctrler.defenseType = 0;   // 0 = 剑防，1 = 手防

// 必须最后调用：传入人物元件（实例名通常为 mc）
$fighter_ctrler.initMc(mc);
```

`initMc` 会创建 [FighterMC](/api/3.3/net.play5d.game.bvn.fighter/FighterMC) 并让人物进入站立。传入 `null` 会报错 `FighterCtrler.initMc Error :: mc is null!`。

详细参数见 [攻击定义 defineAction](./define-action) 和 [FighterCtrler](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler)。

## 变身（万解）

有变身的人物，在主时间轴后面的帧放变身后的定义和另一个人物元件。在人物元件里调用：

```as3
parent.$fighter_ctrler.doWanKai();     // 主时间轴 nextFrame()
parent.$fighter_ctrler.doWanKai(4);    // 主时间轴 gotoAndStop(4)
```

主时间轴跳帧后，那一帧的脚本重新执行 `defineAction`、`initMc`。变身中调用的 `initMc` 不会进入站立，而是让新元件从 **开场** 帧开始播放，状态为 `WAN_KAI_ING`（50）。

`setWankai()` 会检查人物元件里是否有 `万解`、`万解W`、`万解S` 帧，有就开放对应的变身纽带。

## 人物元件里访问控制器

人物元件 `mc` 的帧脚本用 `parent` 访问主时间轴变量，更深一层的子元件用 `parent.parent`：

```as3
// mc 的某一帧
parent.$mc_ctrler.setAttack("砍2");

// mc 里面的子元件
parent.parent.$effect_ctrler.playSoundHit1();
```

## 子元件的自动播放

引擎每帧会把人物元件里的子 MovieClip 往前推一帧（播到最后一帧回到第 1 帧），所以子元件里不需要自己写播放。以下情况除外：

- 实例名是 `AImain`、`bdmn`，或实例名里含 `atm` 的元件；
- 子元件当前帧的帧标签是 `stop`；
- 只有 1 帧的元件。

这一行为来自 `FighterMC.renderChildren()`。
