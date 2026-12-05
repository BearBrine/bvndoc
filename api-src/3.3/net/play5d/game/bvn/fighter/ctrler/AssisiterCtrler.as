

package net.play5d.game.bvn.fighter.ctrler
{
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.ctrl.EffectCtrl;
   import net.play5d.game.bvn.fighter.Assister;
   import net.play5d.game.bvn.fighter.FighterMain;
   import net.play5d.game.bvn.fighter.events.FighterEventDispatcher;
   import net.play5d.game.bvn.fighter.models.FighterHitModel;
   import net.play5d.game.bvn.fighter.models.HitVO;
   import net.play5d.game.bvn.interfaces.IGameSprite;
   
   public class AssisiterCtrler
   {
      
      
      /**
       * 辅助的攻击数据仓库，保存辅助 defineAction 定义过的 HitVO，用法同人物的 $fighter_ctrler.hitModel.
       * 
       * @see net.play5d.game.bvn.fighter.models.FighterHitModel
       */
      public var hitModel:FighterHitModel;
      
      public function AssisiterCtrler() {}
      /**
       * 特效控制器，用法同人物的 $effect_ctrler.
       */
      
      public function get effect() : FighterEffectCtrl {}
      
      public function destory() : void {}
      /**
       * 获取对手对象.
       */
      
      public function getTarget() : IGameSprite {}
      /**
       * 获取主人（召唤辅助的人物）.
       */
      
      public function getOwner() : IGameSprite {}
      /**
       * 获取辅助自身.
       */
      
      public function getSelf() : Assister {}
      /**
       * 设置是否受重力.
       * 
       * @param v false 为不受重力。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.setApplyG(false);
       * </listing>
       */
      
      public function setApplyG(v:Boolean) : void {}
      /**
       * 【常用】辅助退场（已包含 removeSelf）.
       * 
       * @param showEffect 是否播放退场特效。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.finish(true);
       * </listing>
       */
      
      public function finish(showEffect:Boolean = true) : void {}
      /**
       * 【常用】定义辅助的攻击判定，参数同 FighterCtrler.defineAction().
       * 
       * @param id 攻击 id。
       * @param obj 攻击参数，见 HitVO。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.defineAction("atm1", {power:30, hitType:1, hitx:2, hity:6, hurtTime:300, hurtType:0, isBreakDef:false});
       * </listing>
       */
      
      public function defineAction(id:String, obj:Object) : void {}
      /**
       * 主人的 FighterMcCtrler.
       */
      
      public function get owner_mc_ctrler() : FighterMcCtrler {}
      /**
       * 主人的 FighterCtrler.
       */
      
      public function get owner_fighter_ctrler() : FighterCtrler {}
      /**
       * 引擎内部使用.
       */
      
      public function initAssister(assister:Assister) : void {}
      /**
       * 【常用】结束攻击状态，AI 会认为辅助不在攻击.
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.endAct();
       * </listing>
       */
      
      public function endAct() : void {}
      
      public function render() : void {}
      /**
       * 瞬移到对手的位置.
       * 
       * @param x x 偏移（按辅助朝向），null 为不移动。
       * @param y y 偏移，null 为不移动。
       * @param setDirect 移动后是否面向对手。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.moveToTarget(0, 0, true);
       * </listing>
       */
      
      public function moveToTarget(x:Object = null, y:Object = null, setDirect:Boolean = true) : void {}
      /**
       * 转向面对对手.
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.setDirectToTarget();
       * </listing>
       */
      
      public function setDirectToTarget() : void {}
      /**
       * 设置速度（持续移动）.
       * 
       * @param x x 速度，按辅助朝向。
       * @param y y 速度，负数向上。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.move(1, 0);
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
       * $assisterCtrler.damping(1, 0);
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
       * $assisterCtrler.gotoAndPlay("帧名称");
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
       * $assisterCtrler.setTouchFloor("落地");
       * </listing>
       */
      
      public function setTouchFloor(frame:String) : void {}
      /**
       * 判断对手是否正被指定攻击命中，可以同时跳帧.
       * 
       * @param hitId 攻击 id。
       * @param playFrame 命中时跳转的帧标签，null 为不跳。
       * @param includeDefense 对手防住时是否也算命中。
       * 
       * @return 命中返回 true。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.justHit("atm1", "hit", false);
       * </listing>
       */
      
      public function justHit(hitId:String, playFrame:String = null, includeDefense:Boolean = false) : Boolean {}
      /**
       * 检测框碰到对手身体时跳到指定帧.
       * 
       * @param checker 检测框的实例名。
       * @param action 碰到后跳转的帧标签。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.setHitTarget("chk_mc", "砍技12");
       * </listing>
       */
      
      public function setHitTarget(checker:String, action:String) : void {}
      /**
       * 移除辅助自身.
       */
      
      public function removeSelf() : void {}
      /**
       * 发射飞行道具，参数同 FighterMcCtrler.fire().
       * 
       * <p><b>注意：</b>辅助的 fire 只按实例名精确查找攻击定义，不会去掉 atm。实例名要和 defineAction 的 id 完全相同。</p>
       * 
       * @param mcName 飞行道具元件的实例名。
       * @param params 参数对象。
       * 
       * @example
       * <listing version="3.0">
       * $assisterCtrler.fire("zh1atm", {x:{start:15, hit:3}, y:0, hold:2, hits:1});
       * </listing>
       */
      
      public function fire(mcName:String, params:Object = null) : void {}
      /**
       * 生成攻击物，参数同 FighterMcCtrler.addAttacker().
       * 
       * @param mcName 攻击物元件的实例名。
       * @param params 参数对象。
       */
      
      public function addAttacker(mcName:String, params:Object = null) : void {}
      /**
       * 检测框是否碰到主人，可以用来做给队友加效果的辅助.
       * 
       * @param mcName 检测框的实例名。
       * 
       * @return 碰到返回 true。
       */
      
      public function checkHitOwner(mcName:String) : Boolean {}
   }
}
