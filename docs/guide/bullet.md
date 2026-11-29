# 飞行道具 fire

```as3
parent.$mc_ctrler.fire(mcName:String, params:Object = null):void
```

把人物元件里实例名为 `mcName` 的子元件变成独立的飞行道具（[Bullet](/api/3.3/net.play5d.game.bvn.fighter/Bullet)）。攻击定义按 [实例名规则](./naming) 查找：先找 id 等于 `mcName` 的 `defineAction`，找不到再去掉 `atm` 查找。

如果这一帧人物元件里还没有这个子元件，引擎会在下一帧再试一次。

## params

以下字段来自 3.3 `Bullet.as` 构造函数。

| 字段 | 写法 | 说明 |
|---|---|---|
| `x` | 数字或对象 | x 方向速度（按人物朝向）。数字表示恒定速度，对象写法见下 |
| `y` | 数字或对象 | y 方向速度，负数向上 |
| `hold` | 秒 | 存在时间，乘以游戏帧率（`GameConfig.FPS_GAME`，默认 60）换算成帧。`-1` 为不限。到时跳 `timeout` 帧，没有这个帧就直接移除 |
| `hits` | int | 命中多少次后消失 |
| `hp` | Number | 飞行道具的血量，抵消规则待确认 |

`x`、`y` 的对象写法：

| 字段 | 说明 |
|---|---|
| `start` | 初速度 |
| `add` | 每帧加速度（引擎内部会乘以 2） |
| `max` / `min` | 速度上下限 |
| `hit` | 命中后的速度 |

## 示例

```as3
// 匀速向前，存在 2 秒，命中 1 次消失
parent.$mc_ctrler.fire("zh1atm", {x:20, hold:2, hits:1});

// 从 13 加速到 30
parent.$mc_ctrler.fire("cbs1atm", {x:{start:13, add:2, max:30}, hold:5, hits:1});

// 空中斜向下
parent.$mc_ctrler.fire("tkatm", {x:16, y:12, hold:0.5, hits:1});
```

飞行道具元件内部的帧标签（`loop`、`hit`、`timeout` 等）见 [帧标签](./frame-labels#飞行道具元件里的帧标签)。
