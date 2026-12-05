# 动态调整攻击数据

`defineAction` 定义的攻击数据并不是定死的。它们保存在 `$fighter_ctrler.hitModel` 里，可以在战斗中随时取出来修改，做出伤害成长、随机伤害、按血量变化、击打效果轮换之类的效果。

::: info 来源
本页整理自 BearBrine 的教程《攻击数据的动态调整》（以 3.3 为基准）。原文从反编译分析讲起，适合想自己研究 BVN 机制的作者；这里只保留结论和用法。
:::

## 攻击数据存在哪里

人物第 1 帧常见的这行代码：

```as3
defineAction = $fighter_ctrler.defineAction;
```

只是给函数起了个短名字，下面三种写法效果完全一样：

```as3
defineAction("tk", {power:40, hitType:2, hitx:3, hity:8, hurtTime:400, hurtType:0, isBreakDef:false});
$fighter_ctrler.defineAction("tk", {/* 同上 */});
$fighter_ctrler.hitModel.addHitVO("tk", {/* 同上 */});
```

调用链是：[FighterCtrler.defineAction()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler#defineAction) → [hitModel](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler#hitModel)（[FighterHitModel](/api/3.3/net.play5d.game.bvn.fighter.models/FighterHitModel)）的 `addHitVO()` → 用第二个参数创建一个 [HitVO](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO)，按 id 存起来。

`hitModel` 是公有属性，`getHitVO(id)` 也是公有方法，所以随时都能取回这个 HitVO：

```as3
// id 必须已经定义过，否则返回 null，直接访问属性会报错
$fighter_ctrler.hitModel.getHitVO("攻击id").power;
```

HitVO 的所有属性都是公有的，能填进 defineAction 的字段都能改，见 [HitVO 属性说明](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO)。

## 示例

以下代码写在人物元件的帧上，所以用 `parent.`。

### 每放一次伤害增加

写在招1的出招帧上：

```as3
parent.$fighter_ctrler.hitModel.getHitVO("zh1").power += 50;
```

### 随机伤害

```as3
parent.$fighter_ctrler.hitModel.getHitVO("zh1").power = 20 + Math.random() * 200;
```

### 血量越低伤害越高

```as3
if (parent.$fighter_ctrler.hp > 0) { // 防止除以 0
    parent.$fighter_ctrler.hitModel.getHitVO("zh1").power = 1000 / parent.$fighter_ctrler.hp * 20;
}
```

### 击打效果轮换

```as3
var hv = parent.$fighter_ctrler.hitModel.getHitVO("zh1");
if (hv.hitType == 11) {
    hv.hitType = 1;
} else {
    hv.hitType += 1;
}
```

### 批量修改

[getHitVOLike()](/api/3.3/net.play5d.game.bvn.fighter.models/FighterHitModel#getHitVOLike) 取出 id 里包含某段文字的全部攻击：

```as3
var list = parent.$fighter_ctrler.hitModel.getHitVOLike("bs");
for (var i = 0; i < list.length; i++) {
    list[i].power *= 1.2;
}
```

## 注意事项

- **改的是同一个对象**：`getHitVO` 返回的是仓库里的原对象，改完之后所有使用这个 id 的攻击都会变，直到你再改回来。
- **已经发射的飞行道具不受影响**：`fire()` 发射时会复制一份 HitVO，之后再修改只影响下一次发射。
- **不要用重新 defineAction 来修改**：同一个 id 再次 defineAction 会创建一个新对象。引擎会按帧缓存攻击框对应的 HitVO，已经出现过的攻击帧可能还在用旧对象；新对象的 `powerRate`（闯关模式等的攻击倍率）也会变回 1。要改数据请用 `getHitVO()` 改属性。
- **id 要存在**：`getHitVO` 找不到时返回 null，不确定时先判断 `if (hv) {...}`。

## 顺带：取得人物主体

`addHitVO` 会把 HitVO 的 [owner](/api/3.3/net.play5d.game.bvn.fighter.models/HitVO#owner) 设为人物主体（[FighterMain](/api/3.3/net.play5d.game.bvn.fighter/FighterMain)），而 `owner` 是公有的。3.3 里人物主体的大部分访问途径都是私有的，这是目前最简洁的获取方式：

```as3
// 主时间轴：定义一个不会实际使用的攻击
defineAction("__self__", null);
// 取得人物主体
var $self_main = $fighter_ctrler.hitModel.getHitVO("__self__").owner;
```

人物主体能访问气、能量、霸体状态、速度等大量属性，是做高级效果的基础。
