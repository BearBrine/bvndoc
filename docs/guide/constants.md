# 常量速查

## FighterActionState 人物动作状态

[getTargetState()](/api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler#getTargetState) 返回对手的这个值，`FighterMain.actionState` 是自己的。来自 [FighterActionState](/api/3.3/net.play5d.game.bvn.fighter/FighterActionState)。

| 值 | 常量 | 含义 |
|---|---|---|
| 0 | `NORNAL` | 普通（站立、走等）。源码里就拼成 NORNAL |
| 10 | `ATTACK_ING` | 普攻中 |
| 11 | `SKILL_ING` | 技能中 |
| 12 | `BISHA_ING` | 必杀中 |
| 13 | `BISHA_SUPER_ING` | 超必杀中 |
| 14 | `JUMP_ING` | 跳跃中 |
| 15 | `DASH_ING` | 瞬步中 |
| 16 | `HURT_ACT_ING` | 当身动作中（`setHurtAction`） |
| 20 | `DEFENCE_ING` | 防御中 |
| 21 | `HURT_ING` | 被打硬直中 |
| 22 | `HURT_FLYING` | 被击飞中 |
| 23 | `HURT_DOWN` | 倒地 |
| 24 | `HURT_DOWN_TAN` | 倒地弹起 |
| 30 | `DEAD` | 死亡 |
| 40 | `FREEZE` | 冻结（`endAct()` 之后） |
| 50 | `WAN_KAI_ING` | 变身中 |
| 60 | `KAI_CHANG` | 开场 |
| 61 | `WIN` | 胜利 |
| 62 | `LOSE` | 失败 |

## FighterDefenseType 防御类型

| 值 | 常量 | 含义 |
|---|---|---|
| 0 | `SWOARD` | 剑防 |
| 1 | `HAND` | 手防 |

## HitType 打击类型

见 [攻击定义](./define-action#hittype-打击类型)。

## 数值

| 项目 | 值 | 来源 |
|---|---|---|
| 气上限 `qiMax` | 300（三格） | `FighterMain` |
| 辅助气上限 `fzqiMax` | 100 | `FighterMain` |
| 能量上限 `energyMax` | 100 | `FighterMain` |
| 默认移动速度 `speed` | 6 | `FighterMain` |
| 默认跳跃力 `jumpPower` | 15 | `FighterMain` |
| 默认空中跳跃次数 `jumpTimes` | 2 | `FighterMain` |
| `setBisha` / `setBishaUP` / `setBishaAIR` 默认耗气 | 100 | `FighterMcCtrler` |
| `setBishaSUPER` 默认耗气 | 300 | `FighterMcCtrler` |
| 游戏帧率 `GameConfig.FPS_GAME` | 60（可被设置修改） | `GameConfig` |
