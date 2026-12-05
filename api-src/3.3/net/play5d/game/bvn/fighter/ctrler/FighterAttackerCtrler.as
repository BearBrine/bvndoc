

package net.play5d.game.bvn.fighter.ctrler
{
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.fighter.Assister;
   import net.play5d.game.bvn.fighter.FighterAttacker;
   import net.play5d.game.bvn.fighter.FighterMain;
   import net.play5d.game.bvn.fighter.events.FighterEventDispatcher;
   import net.play5d.game.bvn.fighter.models.HitVO;
   import net.play5d.game.bvn.interfaces.IGameSprite;
   
   public class FighterAttackerCtrler
   {
      /**
       * 特效控制器，等同于主人的 $effect_ctrler.
       */
      
      
      public var effect:FighterEffectCtrl;
      
      public var ownerMc:FighterMcCtrler;
      
      public function FighterAttackerCtrler(attacker:FighterAttacker) {}
      /**
       * 主人的 FighterMcCtrler，主人不是人物时为 null.
       */
      
      public function get owner_mc_ctrler() : FighterMcCtrler {}
      /**
       * 主人的 FighterCtrler，主人不是人物时为 null.
       */
      
      public function get owner_fighter_ctrler() : FighterCtrler {}
      
      public function destory() : void {}
      /**
       * 【常用】结束攻击状态，用于 AI 判断.
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.endAct();
       * </listing>
       */
      
      public function endAct() : void {}
      
      public function render() : void {}
      /**
       * 停止跟随对手.
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.stopFollowTarget();
       * </listing>
       */
      
      public function stopFollowTarget() : void {}
      /**
       * 移动到对手的位置.
       * 
       * @param offsetX x 偏移。
       * @param offsetY y 偏移。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.moveToTarget(0, 0);
       * </listing>
       */
      
      public function moveToTarget(offsetX:Number = NaN, offsetY:Number = NaN) : void {}
      /**
       * 【常用】设置速度（持续移动）.
       * 
       * @param x x 速度，按朝向。
       * @param y y 速度，负数向上。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.move(10, 0);
       * </listing>
       */
      
      public function move(x:Number = 0, y:Number = 0) : void {}
      /**
       * 设置阻力（速度递减）.
       * 
       * @param x x 阻力。
       * @param y y 阻力。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.damping(1, 0);
       * </listing>
       */
      
      public function damping(x:Number = 0, y:Number = 0) : void {}
      /**
       * 停止播放.
       */
      
      public function stop() : void {}
      /**
       * 跳到帧标签并播放.
       * 
       * @param frame 帧标签。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.gotoAndPlay("帧名称");
       * </listing>
       */
      
      public function gotoAndPlay(frame:String) : void {}
      /**
       * 跳到帧标签并停止.
       * 
       * @param frame 帧标签。
       */
      
      public function gotoAndStop(frame:String) : void {}
      /**
       * 设置落地时跳转的帧.
       * 
       * @param frame 帧标签。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.setTouchFloor("落地");
       * </listing>
       */
      
      public function setTouchFloor(frame:String) : void {}
      /**
       * 判断对手是否正被指定攻击命中.
       * 
       * @param hitId 攻击 id。
       * 
       * @return 命中返回 true。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.justHit("k1");
       * </listing>
       */
      
      public function justHit(hitId:String) : Boolean {}
      /**
       * 检测框碰到对手身体时跳到指定帧.
       * 
       * @param checker 检测框的实例名。
       * @param action 碰到后跳转的帧标签。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.setHitTarget("chk_mc", "帧名称");
       * </listing>
       */
      
      public function setHitTarget(checker:String, action:String) : void {}
      /**
       * 设置是否可以穿过地图边界.
       * 
       * @param v true 为可以穿过。
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.setCrossMap(false);
       * </listing>
       */
      
      public function setCrossMap(v:Boolean) : void {}
      /**
       * 【常用】移除攻击物自身.
       * 
       * @example
       * <listing version="3.0">
       * $attacker_ctrler.removeSelf();
       * </listing>
       */
      
      public function removeSelf() : void {}
      /**
       * 攻击物发射飞行道具，参数同 FighterMcCtrler.fire().
       * 
       * <p>攻击定义使用主人的 defineAction。</p>
       * 
       * @param mcName 飞行道具元件的实例名。
       * @param params 参数对象。
       */
      
      public function fire(mcName:String, params:Object = null) : void {}
   }
}
