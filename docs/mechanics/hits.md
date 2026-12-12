# 判定与运行时信息

适用原版 BVN 3.3。源码见 `ctrl/game_ctrls/GameMainLogicCtrler.as`、同目录的 FighterEventCtrl、`fighter/` 下的人物与攻击物类及 `interfaces/BaseGameSprite.as`。材料见《BVN 3.x 游戏机制知识整理》§4–6。

## 身体接触和命中是两次检查

**源码确认**：在[跨队遍历](./update)中，renderHit 关闭时两项检查都返回。

- **身体碰撞**。checkBodyHit 要求双方都是 BaseGameSprite，任一方 isCross 为真便退出。使用双方 getBodyArea()，缺少矩形时无法处理身体重叠。
- **攻击命中**。仅动画刻检查。checkHit 分别取双方当前攻击和对方身体框。对 BaseGameSprite，isAllowBeHit 为假时忽略其受击矩形。getHitObj 按数组顺序返回首个与目标有非空交集的 currentArea 对应的攻击和交集。两个方向的结果先算好，再分别调用受击方 beHit 和攻击方 hit。

因此，能穿过对手与能否被攻击是两个问题。仅看到攻击框重叠，也不能据此断定最终扣血。

## 从定义追到受击记录

| 想查什么 | 读取入口 | 限制 |
| --- | --- | --- |
| 已登记的攻击 | [FighterHitModel](/api/3.3/net.play5d.game.bvn.fighter.models/FighterHitModel) 的 getHitVO、getHitVOLike | 后者按 ID 子串匹配。传空串可匹配当前所有键，无法反推出技能和帧的完整对应关系 |
| 此刻有效的框 | [FighterMain.getCurrentHits](/api/3.3/net.play5d.game.bvn.fighter/FighterMain#getCurrentHits)、getBodyArea | 常规路径按实际帧读缓存。FighterMC.renderAnimate 推进后查找框，输入阶段可能尚未刷新。爆发攻击有单独返回路径 |
| 自己受到的攻击 | [getLastHurtHitVO()](/api/3.3/net.play5d.game.bvn.fighter/FighterMain#getLastHurtHitVO) 和结果的 owner | 当前受击列表清空后返回 null。lastHitVO 由己方 hit 写入，方向不同 |

FighterCtrler.getCurrentHits 会写回 HitVO.currentArea。做逐刻记录时应保存当时的数值，只保留对象引用可能读到后续变化。字段与修改方法见[攻击定义](/guide/define-action)和[动态调整攻击数据](/guide/dynamic-hitvo)。

## 场上对象如何识别

**源码确认**：从 GameState.getGameSprites() 遍历，先分辨对象类型。人物和辅助的 data 指向 FighterVO，可查 id、name、comicType；对战队伍另看 team。配置 ID、BaseGameSprite 初始化生成的实例 id 和攻击定义 ID 用途不同。

材料称可读取“创建 ID”。在 3.3 的 fire 和 addAttacker 路径中，mcName 用于找到子剪辑，FighterEventCtrl 将该剪辑传给构造函数。[FighterAttacker.name](/api/3.3/net.play5d.game.bvn.fighter/FighterAttacker#name) 和仍持有剪辑时的 [Bullet.mc](/api/3.3/net.play5d.game.bvn.fighter/Bullet#mc).name 能读到实例名。没有据此确认两者都保存独立且不可变的创建 ID。制作方法见[攻击物](/guide/attacker)、[飞行道具](/guide/bullet)和[辅助](/guide/assister)。

## 自动分析可读到哪一步

- [BaseGameSprite](/api/3.3/net.play5d.game.bvn.interfaces/BaseGameSprite) 提供 hp、hpMax、getVelocity()、isInAir、isAllowBeHit。FighterMain 另有 qi、energy、speed、jumpPower、isSteelBody 等。最大值未必等于开局值，需要初始数据时应另行采样。
- 当身可结合 FighterAction.hurtAction 查看。renderCheckTargetHit 还能用独立检测框触发动作。普通攻击框无法覆盖所有范围触发、吸附或自定义效果。
- Bullet 可查 speed、addSpeed、hitTimes 等。FighterAttacker 可查跟随开关和拥有者。仅凭字段无法预知后续帧脚本如何修改行为。

**开发经验**：人物提供的 getHitRange 范围可能较宽，也可能为空。精确帧数表、轨迹、隐藏变量和多形态逻辑需要按人物观察或审查源码；缺少源码时应把未覆盖的路径标为待验证。
