# 源码命名勘误（Jianlish / 拼音 / 拼写）

记录 BVN 3.3 源码 API 中常见的拼音、中英混搭、拼写错误与命名不一致。调用或搜索时须以**源码写法**为准。

## 拼音与中英混搭

| 源码写法 | 常见位置 | 含义 / 修正 |
|---|---|---|
| `qi` / `qiMax` / `addQi` / `useQi` | `FighterMain`、`FighterMcCtrler` | 气（必杀能量槽） |
| `fzqi` / `fzqiMax` | `FighterMain`、`QiBar` | 辅助气（辅助槽，`fz` = 辅助） |
| `zhao1` / `zhao2` / `zhao3` | `FighterAction`、`FighterMcCtrler`、`IFighterActionCtrl` | 招式 1–3（`U` / `S+U` / `W+U`） |
| `bisha` / `bishaUP` / `bishaSUPER` / `bishaAIR` | `FighterAction`、`FighterMcCtrler`、`IFighterActionCtrl` | 必杀 / 上必杀 / 超必杀 / 空中必杀 |
| `BISHA_ING` / `BISHA_SUPER_ING` / `isBishaIng` | `FighterActionState` | 必杀进行中（英文 `-ing` 直接拼在拼音后；同类还有 `ATTACK_ING`、`SKILL_ING`、`JUMP_ING`、`DASH_ING`、`HURT_ING`、`HURT_ACT_ING`） |
| `KAN` / `KAN_HEAVY` / `DA` / `DA_HEAVY` | `HitType` | 砍 / 重砍 / 打 / 重打 |
| `kanmian` / `tkanmian` / `tzmian` / `kj1mian` / `kj2mian` / `zh1mian`–`zh3mian` / `bsmian` / `sbsmian` / `cbsmian` / `kbsmian` | `FighterHitRange` | AI 攻击范围元件名（`kan` 砍、`tk` 跳砍、`tz` 跳招、`kj` 砍技、`zh` 招、`bs` 必杀、`sbs` 上必杀、`cbs` 超必杀、`kbs` 空中必杀；`mian` 含义见文末待确认） |
| `KAI_CHANG` | `FighterActionState` | 开场动画状态 |
| `HURT_DOWN_TAN` | `FighterActionState` | 倒地弹起（`tan` = 弹） |
| `HIT_FLOOR_TAN_Y_MIN` / `HIT_FLOOR_TAN_Y_MAX` | `GameConfig` | 击飞落地 Y 轴反弹速度下限 / 上限（`tan` = 弹） |
| `setSteelBody` / `isSteelBody` / `isSuperSteelBody` | `FighterMcCtrler`、`FighterMain` | 霸体 / 超级霸体（直译“钢铁之躯”） |

## 万解（Bankai）的写法

源码里统一没有使用 `bankai`，而是用 `wankai`（万解拼音）并混杂了大小写与 `wai` 拼写错误：

| 源码写法 | 常见位置 | 说明 |
|---|---|---|
| `WanKai` / `wanKai` | `FighterCtrler.doWanKai()`、`FighterEffectCtrl.startWanKai()` / `endWanKai()`、`EffectCtrl.wanKai()` | 驼峰，`Wan` + `Kai` |
| `Wankai` / `wankai` | `FighterMcCtrler.setWankai()`、`FighterMain.hasWankai()`、`GameInputer.wankai()`、`IGameInput.wankai()` | 仅首字母大写或全小写 |
| `waiKai` / `waiKaiW` / `waiKaiS` | `FighterAction`、`IFighterActionCtrl`、`FighterKeyCtrl`、`FighterAICtrl` | `wan` 误拼成 `wai` |
| `waikai` | `JoyStickConfigVO.waikai` | `wan` 误拼成 `wai` 且全小写 |
| `WAN_KAI_ING` | `FighterActionState` | 变身 / 万解进行中 |

## 拼写错误（人物制作常用 API）

| 源码写法 | 常见位置 | 正确拼写 / 含义 |
|---|---|---|
| `specailSkill` | `IFighterActionCtrl`、`FighterKeyCtrl`、`FighterAICtrl` | `specialSkill`（灵替；`FighterAILogic` 中拼对了） |
| `AssisiterCtrler` | `fighter.ctrler.AssisiterCtrler`、`Assister.getCtrler()` | `AssisterCtrler`（辅助控制器） |
| `destory` / `isDestoryed` | 各控制器、`BaseGameSprite`、`IGameSprite`、`Bullet` | `destroy` / `isDestroyed` |
| `initlize` | `IFighterActionCtrl`、`FighterMain`、`FighterMC`、`EffectModel` 等 | `initialize` |
| `applayG` | `BaseGameSprite` | `applyG`（施加重力） |
| `NORNAL` | `FighterActionState` | `NORMAL`（普通/待机状态） |
| `SWOARD` | `FighterDefenseType` | `SWORD`（持刀防御） |
| `DEFENCE_ING` | `FighterActionState` | 英式拼写 + `-ING`；其他地方多用美式 `defense` |
| `isDefenseHiting` | `FighterAction` | `isDefenseHitting`（防御受击中） |
| `inCludeDefense` | `FighterMcCtrler.justHitToPlay` 参数 | `includeDefense` |
| `ghostJumpDowm` | `FighterAILogic` | `ghostJumpDown`（幽坠） |
| `contactEnemys` | `FighterVO` | `contactEnemies`（关联敌人列表） |

## 拼写错误（引擎 / UI / 工具类）

| 源码写法 | 常见位置 | 正确拼写 / 含义 |
|---|---|---|
| `MessionModel` / `MessionVO` / `MessionStageVO` / `messionComplete` / `setMessionEnemyAttack` | `data`、`ctrl` | `Mission...`（闯关/任务；同处 `missionAllComplete` 拼对了） |
| `SINGLE_ACRADE` | `GameMode` | `SINGLE_ARCADE`（单人街机模式） |
| `GameQuailty` | `GameConfig` / 渲染设置 | `GameQuality`（画质） |
| `ConfrimUI` / `sndConfrim` | UI / 音效 | `ConfirmUI` / `sndConfirm` |
| `GameLoger` / `ILoger` / `Loger` | 日志模块 | `...Logger` |
| `setBgmVolumn` / `setSoundVolumn` | 音效/设置 | `setBgmVolume` / `setSoundVolume` |
| `removeSelecter` | 选择 UI | `removeSelector` |
| `runScriect` | `Debugger` | `runScript` |
| `writeAppFloderFile` | `win.utils.FileUtils` | `writeAppFolderFile` |

## 大小写与命名不一致

| 对比写法 | 位置 | 说明 |
|---|---|---|
| `moveLEFT()` / `moveRIGHT()` vs `moveLeft` / `moveRight` | `IFighterActionCtrl` vs `FighterAction` / `FighterAILogic` | 方向大小写不同 |
| `setActionCtrl` vs `setActionCtrler` | `FighterCtrler` / `FighterMain` vs `FighterMcCtrler` | `Ctrl` 与 `Ctrler` 混用 |
| `owner_mc_ctrler` / `owner_fighter_ctrler` vs `ownerMc` | `FighterAttackerCtrler` / `AssisiterCtrler` | 下划线与驼峰混用 |
| `AI_LEVEL` / `AI_level` / `AILevel` | 全局配置与 `FighterAICtrl` / `FighterAILogic` | 同一概念三种写法 |
| `CDOK` | `FighterAction.CDOK(id)` | `CD`（Cooldown）+ `OK`，冷却是否就绪 |

## 待确认

以下命名含义尚不确定，暂按原样记录：

| 源码写法 | 常见位置 | 推测 |
|---|---|---|
| `FUZHU_QU_ADD_PERFRAME` | `GameConfig` | 可能是 `FUZHU_QI`（辅助气每帧恢复量）的误拼 |
| `NO_TOUCH_BAN_ON_VECY` | `GameConfig` | `BAN` 可能是“板”（单向平台）的拼音 |
| `kanmian` 等后缀 `mian` | `FighterHitRange` | 可能是“面”（范围面），也可能是 `main` 误拼 |
| `_isConting` / `updateConting` / `addContOrder` | `FighterAILogicBase` | 可能是 `Continue` / 连招队列的缩写 |
