

package net.play5d.game.bvn.fighter.ctrler
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.ctrl.game_ctrls.GameCtrl;
   import net.play5d.game.bvn.fighter.FighterMC;
   import net.play5d.game.bvn.fighter.FighterMain;
   import net.play5d.game.bvn.fighter.models.FighterHitModel;
   import net.play5d.game.bvn.fighter.models.HitVO;
   import net.play5d.game.bvn.interfaces.BaseGameSprite;
   import net.play5d.game.bvn.interfaces.IFighterActionCtrl;
   import net.play5d.game.bvn.interfaces.IGameSprite;
   
   public class FighterCtrler
   {
      
      
      /**
       * 攻击数据仓库，保存所有 defineAction 定义过的 HitVO.
       *
       * <p>defineAction(id, obj) 等同于 hitModel.addHitVO(id, obj)。用 hitModel.getHitVO(id) 可以取出 HitVO 并修改属性。</p>
       *
       * @see net.play5d.game.bvn.fighter.models.FighterHitModel
       *
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.hitModel.getHitVO("zh1").power = 200;
       * </listing>
       */
      public var hitModel:FighterHitModel;
      
      public function FighterCtrler() {}
      /**
       * 销毁控制器，引擎内部使用.
       */
      
      public function destory() : void {}
      
      public function getEffectCtrl() : FighterEffectCtrl {}
      
      public function getVoiceCtrl() : FighterVoiceCtrler {}
      /**
       * 【常用】人物的最大血量.
       * 
       * <p>读取时返回人物当前血量；赋值时会同时设置当前血量和最大血量。默认最大血量为 1000。</p>
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.hp = 1200;
       * </listing>
       */
      
      public function get hp() : Number {}
      
      public function set hp(v:Number) : void {}
      /**
       * 人物的最大能量（耐力）.
       * 
       * <p>读取时返回最大能量；赋值时会同时设置当前能量和最大能量。默认为 100。</p>
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.energy = 120;
       * </listing>
       */
      
      public function get energy() : Number {}
      
      public function set energy(v:Number) : void {}
      /**
       * 【常用】人物的移动速度.
       * 
       * <p>默认为 6。<code>$mc_ctrler.movePercent()</code>、<code>dash()</code> 等方法都以这个值为基准。</p>
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.speed = 6;
       * </listing>
       */
      
      public function get speed() : Number {}
      
      public function set speed(v:Number) : void {}
      /**
       * 【常用】人物的跳跃力.
       * 
       * <p>默认为 15。</p>
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.jumpPower = 15;
       * </listing>
       */
      
      public function get jumpPower() : Number {}
      
      public function set jumpPower(v:Number) : void {}
      /**
       * 【常用】人物的体格（重量）.
       * 
       * <p>影响被击飞时的手感。社区习惯：1 瘦弱、2 偏瘦、3 中等、4 偏胖、5 胖、6 以上重型。</p>
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.heavy = 3;
       * </listing>
       */
      
      public function get heavy() : Number {}
      
      public function set heavy(v:Number) : void {}
      /**
       * 【常用】防御类型.
       * 
       * <p>0 为剑防，1 为手防，见 FighterDefenseType。默认为 0。</p>
       * 
       * @see net.play5d.game.bvn.fighter.FighterDefenseType
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defenseType = 1;
       * </listing>
       */
      
      public function get defenseType() : int {}
      
      public function set defenseType(v:int) : void {}
      /**
       * 增加血量.
       * 
       * @param v 增加的血量。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.addHp(10);
       * </listing>
       */
      
      public function addHp(v:Number) : void {}
      /**
       * 按最大血量的比例回血.
       * 
       * @param v 比例，大于 0、小于等于 1。例如 0.15 表示回复最大血量的 15%。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.addHpPercent(0.15);
       * </listing>
       */
      
      public function addHpPercent(v:Number) : void {}
      /**
       * 减少血量.
       * 
       * @param v 减少的血量。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.loseHp(10);
       * </listing>
       */
      
      public function loseHp(v:Number) : void {}
      /**
       * 按最大血量的比例扣血.
       * 
       * @param v 比例，大于 0、小于等于 1。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.loseHpPercent(0.15);
       * </listing>
       */
      
      public function loseHpPercent(v:Number) : void {}
      /**
       * 自身的显示对象（只读）.
       * 
       * @example
       * <listing version="3.0">
       * var me = parent.$fighter_ctrler.self;
       * </listing>
       */
      
      public function get self() : DisplayObject {}
      /**
       * 当前对手的显示对象（只读），没有对手时为 null.
       * 
       * @example
       * <listing version="3.0">
       * var enemy = parent.$fighter_ctrler.target;
       * </listing>
       */
      
      public function get target() : DisplayObject {}
      /**
       * 获取当前对手对象.
       * 
       * <p>返回 IGameSprite，对手是人物时可以转成 FighterMain 使用。没有对手时返回 null。</p>
       * 
       * @return 当前对手。
       * 
       * @example
       * <listing version="3.0">
       * var enemy = parent.$fighter_ctrler.getTargetSP();
       * </listing>
       */
      
      public function getTargetSP() : IGameSprite {}
      /**
       * 【常用】获取对手当前的动作状态.
       * 
       * <p>返回值见 FighterActionState，例如 0 普通、20 防御中、21 被打硬直、40 冻结。对手不是人物或不存在时返回 0。</p>
       * 
       * @return 对手的 actionState。
       * 
       * @see net.play5d.game.bvn.fighter.FighterActionState
       * 
       * @example 对手处于被打硬直时追打
       * <listing version="3.0">
       * if (parent.$fighter_ctrler.getTargetState() == 21) {
       *     parent.$mc_ctrler.gotoAndPlay("追打");
       * }
       * </listing>
       */
      
      public function getTargetState() : int {}
      /**
       * 直接设置对手的速度.
       * 
       * @param x x 方向速度（不按朝向翻转）。
       * @param y y 方向速度，负数向上。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.setTargetVelocity(1, 1);
       * </listing>
       */
      
      public function setTargetVelocity(x:Number, y:Number) : void {}
      /**
       * 设置对手的阻力（速度递减）.
       * 
       * @param x x 方向阻力。
       * @param y y 方向阻力。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.setTargetDamping(0.1, 0.1);
       * </listing>
       */
      
      public function setTargetDamping(x:Number, y:Number) : void {}
      /**
       * 【常用】判断对手是否在指定范围内.
       * 
       * <p>x 按自身朝向计算（正数为面前），y 为对手与自己的纵向差（正数在下方）。不传的方向不检查。</p>
       * 
       * @param rx x 范围 [最小, 最大]。
       * @param ry y 范围 [最小, 最大]。
       * 
       * @return 对手在范围内返回 true；没有对手返回 false。
       * 
       * @example
       * <listing version="3.0">
       * if (parent.$fighter_ctrler.targetInRange([0, 100], [-50, 50])) {
       *     parent.$mc_ctrler.gotoAndPlay("近身");
       * }
       * </listing>
       */
      
      public function targetInRange(rx:Array = null, ry:Array = null) : Boolean {}
      /**
       * 【常用】判断对手当前是否正被指定攻击命中.
       * 
       * @param hitId 攻击 id，即 defineAction 的 id（不带 atm）。
       * @param includeDefense 对手防住时是否也算命中。
       * 
       * @return 命中返回 true。
       * 
       * @see FighterMcCtrler#justHitToPlay()
       * 
       * @example
       * <listing version="3.0">
       * if (parent.$fighter_ctrler.justHit("k1")) {
       *     parent.$mc_ctrler.gotoAndPlay("砍1_HIT");
       * }
       * </listing>
       */
      
      public function justHit(hitId:String, includeDefense:Boolean = false) : Boolean {}
      /**
       * 获取人物的 FighterMcCtrler，等同于 $mc_ctrler.
       * 
       * <p>常用来操作对手：先用 getTargetSP() 拿到对手，再取它的控制器。</p>
       * 
       * @example
       * <listing version="3.0">
       * var targetMcCtrl = parent.$fighter_ctrler.getTargetSP().getCtrler().getMcCtrl();
       * </listing>
       */
      
      public function getMcCtrl() : FighterMcCtrler {}
      /**
       * 引擎内部使用，人物脚本不需要调用.
       */
      
      public function initFighter(fighter:FighterMain) : void {}
      
      public function renderAnimate() : void {}
      
      public function render() : void {}
      
      /**
       * 向已有的动作控制器转交输入控制器。此入口不调用 initlize。
       */
      public function setActionCtrl(ctrler:IFighterActionCtrl) : void {}
      /**
       * 【常用】定义攻击判定.
       * 
       * <p>第二个参数的字段会写入 HitVO：power 攻击力、hitType 打击类型、hitx/hity 受力、hurtTime 硬直时间（毫秒）、hurtType 是否击倒（0 普通受击，1 击飞）、isBreakDef 是否破防。</p>
       * 
       * <p>id 用来匹配人物元件里攻击框的实例名：实例名等于 id，或去掉 atm 后等于 id。当 hitType 为 11 且 isBreakDef 为 true 时视为近身摔技，直接破防。</p>
       * 
       * @param id 攻击 id。
       * @param obj 攻击参数，见 HitVO。
       * 
       * @see net.play5d.game.bvn.fighter.models.HitVO
       * @see net.play5d.game.bvn.data.HitType
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defineAction("tk", {power:30, hitType:1, hitx:2, hity:6, hurtTime:300, hurtType:0, isBreakDef:false});
       * </listing>
       */
      
      public function defineAction(id:String, obj:Object) : void {}
      /**
       * 【常用】定义必杀特写（头像）.
       * 
       * <p>第二个参数是库里设置了链接（导出为类）的位图。定义后在 $effect_ctrler.bisha() 或 startWanKai() 里用 id 调用。</p>
       * 
       * @param id 特写名称。
       * @param face 库中的位图类。
       * 
       * @see FighterEffectCtrl#bisha()
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defineBishaFace("XX特写1", bs1face);
       * </listing>
       */
      
      public function defineBishaFace(id:String, face:Class) : void {}
      /**
       * 【常用】定义受伤语音.
       * 
       * <p>可以传多个声音，受伤时随机播放。声音需要在库中设置链接。</p>
       * 
       * @param params 声音类，可以多个。
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defineHurtSound(snd_hurt1, snd_hurt2);
       * </listing>
       */
      
      public function defineHurtSound(... params) : void {}
      /**
       * 【常用】定义被击飞语音.
       * 
       * @param params 声音类，可以多个。
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defineHurtFlySound(snd_hurt3);
       * </listing>
       */
      
      public function defineHurtFlySound(... params) : void {}
      /**
       * 【常用】定义死亡语音.
       * 
       * @param params 声音类，可以多个。
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.defineDieSound(snd_die);
       * </listing>
       */
      
      public function defineDieSound(... params) : void {}
      /**
       * 【常用】用人物元件初始化人物.
       * 
       * <p>必须在 defineAction 等定义之后调用。正常情况下人物进入站立；变身（doWanKai）后调用时，状态设为变身中，新元件从“开场”帧开始播放。</p>
       * 
       * @param mc 人物元件，通常实例名为 mc。
       * 
       * @example
       * <listing version="3.0">
       * $fighter_ctrler.initMc(mc);
       * </listing>
       */
      
      public function initMc(mc:MovieClip) : void {}
      
      /**
       * 读取当前帧攻击框，更新匹配的 HitVO.currentArea 并返回这些对象的引用。无框时返回 null，有框但没有匹配数据时可返回空数组。
       */
      public function getCurrentHits() : Array {}
      
      /**
       * 将当前身体框转换到场景坐标。取不到框时返回 null。
       */
      public function getBodyArea() : Rectangle {}
      
      public function getHitCheckRect(name:String) : Rectangle {}
      
      public function getCurrentRect(rect:Rectangle, cacheId:String = null) : Rectangle {}
      /**
       * 【常用】执行变身（万解）.
       * 
       * <p>主时间轴跳到下一帧（frame 为 0 时）或指定帧，那一帧需要重新 defineAction 和 initMc。</p>
       * 
       * @param frame 主时间轴要跳到的帧号，0 表示下一帧。
       * 
       * @see #initMc()
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.doWanKai();
       * </listing>
       */
      
      public function doWanKai(frame:int = 0) : void {}
      /**
       * 【常用】转向面对对手.
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.setDirectToTarget();
       * </listing>
       */
      
      public function setDirectToTarget() : void {}
      /**
       * 【常用】立即位移一次.
       * 
       * @param x x 方向位移，按自身朝向。
       * @param y y 方向位移，负数向上。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.moveOnce(50, 0);
       * </listing>
       */
      
      public function moveOnce(x:Number = 0, y:Number = 0) : void {}
      /**
       * 【常用】瞬移到对手的位置.
       * 
       * <p>x、y 为相对对手的偏移，x 按自身朝向计算。填 null 表示这个方向不移动。x 为正数且对手靠近版边时，会自动换到对手的另一侧。</p>
       * 
       * @param x x 偏移，null 为不移动。
       * @param y y 偏移，null 为不移动。
       * @param setDirect 移动后是否面向对手。
       * 
       * @example 瞬移到对手身后
       * <listing version="3.0">
       * parent.$fighter_ctrler.moveToTarget(-60, 0, true);
       * </listing>
       */
      
      public function moveToTarget(x:Object = null, y:Object = null, setDirect:Boolean = true) : void {}
      /**
       * 设置是否可以穿过其他人物.
       * 
       * <p>只影响人物之间的碰撞，被打判定仍然以受击框为准。</p>
       * 
       * @param v true 为可以穿过。
       * 
       * @example
       * <listing version="3.0">
       * parent.$fighter_ctrler.setCross(true);
       * </listing>
       */
      
      public function setCross(v:Boolean) : void {}
      
      public function getHitRange(id:String) : Rectangle {}
   }
}
