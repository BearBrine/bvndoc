

package net.play5d.game.bvn.fighter
{
   import flash.display.MovieClip;
   import flash.geom.ColorTransform;
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.ctrl.GameLogic;
   import net.play5d.game.bvn.data.FighterVO;
   import net.play5d.game.bvn.data.TeamVO;
   import net.play5d.game.bvn.fighter.ctrler.FighterBuffCtrler;
   import net.play5d.game.bvn.fighter.ctrler.FighterCtrler;
   import net.play5d.game.bvn.fighter.models.HitVO;
   import net.play5d.game.bvn.interfaces.BaseGameSprite;
   import net.play5d.game.bvn.interfaces.IFighterActionCtrl;
   import net.play5d.game.bvn.interfaces.IGameSprite;
   
   /**
    * 人物主体对象.
    * 
    * <p>保存人物的血量、气、能量、速度、霸体等状态，是做高级效果的基础。人物脚本里的 $fighter_ctrler、$mc_ctrler 都是围绕它工作的。</p>
    * 
    * <p>3.3 里人物主体的大部分访问途径都是私有的。最简洁的获取方式是借 HitVO 的 owner：</p>
    * 
    * @see net.play5d.game.bvn.fighter.models.HitVO#owner
    * 
    * @example 取得人物主体
    * <listing version="3.0">
    * // 主时间轴：定义一个不会实际使用的攻击
    * defineAction("__self__", null);
    * var $self_main = $fighter_ctrler.hitModel.getHitVO("__self__").owner;
    * 
    * // 之后就可以访问人物主体的属性，例如
    * trace($self_main.qi, $self_main.energy);
    * </listing>
    */
   public class FighterMain extends BaseGameSprite
   {
      
      
      public var qi:Number = 0;
      
      public const qiMax:Number = 300;
      
      public var energy:Number = 100;
      
      public var energyMax:Number = 100;
      
      public var energyOverLoad:Boolean = false;
      
      public var customHpMax:int = 0;
      
      public var fzqi:Number = 100;
      
      public const fzqiMax:Number = 100;
      
      public var speed:Number = 6;
      
      public var jumpPower:Number = 15;
      
      public var isSteelBody:Boolean = false;
      
      public var isSuperSteelBody:Boolean = false;
      
      public var data:FighterVO;
      
      public var airHitTimes:int = 1;
      
      public var jumpTimes:int = 2;
      
      /**
       * 人物大类状态，取值见 FighterActionState。多个技能可共用同一状态。
       */
      public var actionState:int = 0;
      
      public var defenseType:int = 0;
      
      /**
       * 在自身 hit 回调中记录的攻击。查询自己受到的攻击请用 getLastHurtHitVO。
       */
      public var lastHitVO:HitVO;
      
      public var hurtHit:HitVO;
      
      public var defenseHit:HitVO;
      
      public var targetTeams:Vector.<TeamVO>;
      
      public function FighterMain(mainMc:MovieClip) {}
      
      public function get colorTransform() : ColorTransform {}
      
      public function set colorTransform(v:ColorTransform) : void {}
      
      public function changeColor(v:ColorTransform) : void {}
      
      public function resumeColor() : void {}
      
      override public function destory(dispose:Boolean = true) : void {}
      
      override public function set attackRate(value:Number) : void {}
      
      public function currentHurtDamage() : int {}
      
      /**
       * 读取当前受击列表末项。列表未建立或 clearHurtHits 清空后返回 null。可从结果的 owner 查询来源。
       */
      public function getLastHurtHitVO() : HitVO {}
      
      /**
       * 当前受击列表中只要有一次攻击带 isBreakDef 就返回 true。
       */
      public function hurtBreakHit() : Boolean {}
      
      public function clearHurtHits() : void {}
      
      public function getCtrler() : FighterCtrler {}
      
      public function getBuffCtrl() : FighterBuffCtrler {}
      
      public function getCurrentTarget() : IGameSprite {}
      
      public function getTargets() : Vector.<IGameSprite> {}
      
      /**
       * 返回 FighterMC 包装对象。人物控制器或动作控制器缺失时返回 null。
       */
      public function getMC() : FighterMC {}
      
      /**
       * 人物控制器存在时转交输入控制器并调用其 initlize。请传入有效实例，人物控制器缺失时不执行。
       */
      public function setActionCtrl(ctrler:IFighterActionCtrl) : void {}
      
      public function initlize() : void {}
      
      override public function renderAnimate() : void {}
      
      override public function render() : void {}
      
      public function jump() : void {}
      
      /**
       * 存在爆发攻击且 _explodeHitFrame 小于 8 时只返回该攻击组成的数组，否则委托 FighterCtrler，可能返回 null。
       */
      override public function getCurrentHits() : Array {}
      
      /**
       * 返回场景中的身体矩形。人物控制器或身体框缺失时返回 null。
       */
      override public function getBodyArea() : Rectangle {}
      
      override public function hit(hitvo:HitVO, target:IGameSprite) : void {}
      
      override public function beHit(hitvo:HitVO, hitRect:Rectangle = null) : void {}
      
      /**
       * 能量达到 v 时返回 true。allowOverflow 为 true 且未过载时，即使能量不足也返回 true。
       */
      public function hasEnergy(v:Number, allowOverflow:Boolean = false) : Boolean {}
      
      public function useEnergy(v:Number) : void {}
      
      public function useQi(v:Number) : Boolean {}
      
      public function addQi(v:Number) : void {}
      
      public function sayIntro() : void {}
      
      public function win() : void {}
      
      public function idle() : void {}
      
      public function lose() : void {}
      
      public function getHitRange(id:String) : Rectangle {}
      
      public function energyExplode() : void {}
      
      public function replaceSkill() : void {}
      
      override public function getArea() : Rectangle {}
      
      public function hasWankai() : Boolean {}
      
      public function die() : void {}
      
      public function relive() : void {}
   }
}
