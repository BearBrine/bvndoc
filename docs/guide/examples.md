# 常见示例

以下代码都写在人物元件 `mc` 的帧上，所以用 `parent.` 访问控制器。

## 必杀：检测命中后分支

```as3
// 必杀 第 1 帧
parent.$mc_ctrler.setSteelBody(true);              // 霸体
parent.$effect_ctrler.bisha(false, "必杀1");        // 必杀演出和头像（defineBishaFace 定义的 id）
parent.$mc_ctrler.setHitTarget("bs_chkm", "必杀_CHK"); // 检测框碰到对手就跳

// 必杀_CHK 之后的某帧：bs1 命中就进入追打
parent.$mc_ctrler.justHitToPlay("bs1", "必杀_HIT");

// 收招
parent.$effect_ctrler.endBisha();
parent.$mc_ctrler.endAct();

// 最后一帧
parent.$mc_ctrler.idle();
```

## 空中招式落地切换

```as3
parent.$mc_ctrler.move(0, 16);                     // 向下砸
parent.$mc_ctrler.setTouchFloor("跳招_TF", true);   // 落地时跳到 跳招_TF
```

## 瞬移到对手身后

```as3
parent.$fighter_ctrler.moveToTarget(-60, 0, true);  // x 按自身朝向偏移，并转向对手
parent.$effect_ctrler.shine(0xFFFFFF);
```

## 瞬步

```as3
// 瞬步开头
parent.$mc_ctrler.dash(3);
parent.$effect_ctrler.dash();

// 瞬步结尾
parent.$mc_ctrler.dashStop(0.25);
```

## 吸附对手

```as3
// 让对手跟随人物元件里实例名为 move_mc 的子元件移动
parent.$mc_ctrler.moveTarget({followmc:"move_mc", speed:5});

// 解除
parent.$mc_ctrler.moveTarget(null);
```

::: warning
3.3 的 `moveTarget(null)` 没有判空：当前没有吸附时调用会报错。`endAct()` 和 `idle()` 也会解除吸附，收招时一般不用再单独调用。
:::

::: tip 想补充示例？
欢迎把你常用的写法发给维护者，或者直接写进对应方法的 `@example` 注释里，见 [如何编写 API 注释](./contributing)。
:::
