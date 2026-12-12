

package net.play5d.game.bvn.fighter
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.fighter.ctrler.FighterMcCtrler;
   import net.play5d.game.bvn.fighter.events.FighterEventDispatcher;
   import net.play5d.game.bvn.fighter.models.FighterHitModel;
   import net.play5d.game.bvn.fighter.models.HitVO;
   import net.play5d.game.bvn.fighter.utils.McAreaCacher;
   import net.play5d.game.bvn.utils.MCUtils;
   
   public class FighterMC
   {
      
      public function FighterMC() {}
      
      /**
       * 最近一次 goFrame 写入的目标名。自然播放跨过标签时不会刷新。
       */
      public function get currentFrameName() : String {}
      
      /**
       * 读取内部 MovieClip.currentFrame，即实际帧号。需先完成影片剪辑初始化。
       */
      public function getCurrentFrame() : int {}
      
      /**
       * 返回 goFrame 以来的动画更新计数。跳帧时归零，主动画停止步进时仍可递增。
       */
      public function getCurrentFrameCount() : int {}
      
      public function get x() : Number {}
      
      public function set x(v:Number) : void {}
      
      public function get y() : Number {}
      
      public function set y(v:Number) : void {}
      
      public function initlize(mc:MovieClip, fighter:FighterMain, mcCtrler:FighterMcCtrler) : void {}
      
      public function destory() : void {}
      
      public function getChildByName(name:String) : DisplayObject {}
      
      /**
       * 按播放开关推进主时间轴，再更新子元件、身体框和攻击框缓存，并处理计数与延迟跳转。
       */
      public function renderAnimate() : void {}
      
      public function goFrame(name:String, isPlay:Boolean = true, playFrame:int = 0, goFrameDelay:Object = null) : void {}
      
      public function stopRenderMainAnimate() : void {}
      
      public function resumeRenderMainAnimate() : void {}
      
      public function checkFrame(name:String) : Boolean {}
      
      public function getCurrentHitSprite() : Array {}
      
      public function getCurrentBodyArea() : Rectangle {}
      
      /**
       * 按实际帧号读取攻击框缓存。可能返回 null，场景坐标下的攻击数据请查 FighterCtrler.getCurrentHits。
       */
      public function getCurrentHitArea() : Array {}
      
      public function getCheckHitRect(name:String) : Rectangle {}
      
      public function playHurtFly(hitx:Number, hity:Number, showBeHit:Boolean = true) : void {}
      
      public function playHurtDown() : void {}
      
      public function stopHurtFly() : void {}
      
      public function getHitRange(id:String) : Rectangle {}
   }
}
