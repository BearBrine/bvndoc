

package net.play5d.game.bvn.fighter.ctrler
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import net.play5d.game.bvn.Debugger;
   import net.play5d.game.bvn.ctrl.EffectCtrl;
   import net.play5d.game.bvn.ctrl.SoundCtrl;
   import net.play5d.game.bvn.fighter.FighterMain;
   import net.play5d.game.bvn.interfaces.BaseGameSprite;
   
   public class FighterEffectCtrl
   {
      
      public function FighterEffectCtrl(target:BaseGameSprite) {}
      
      public function destory() : void {}
      /**
       * 登记必杀特写，人物脚本请用 FighterCtrler.defineBishaFace().
       */
      
      public function setBishaFace(id:String, face:Class) : void {}
      /**
       * 【常用】全屏闪光.
       * 
       * <p>白色时透明度 0.3，其他颜色 0.2。</p>
       * 
       * @param color 颜色，0xRRGGBB。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.shine(0xFFFFFF);
       * </listing>
       */
      
      public function shine(color:uint = 16777215) : void {}
      /**
       * 【常用】震屏一次.
       * 
       * <p>实际只做纵向震动，幅度取 powX、powY 中较大的值。</p>
       * 
       * @param powX 横向幅度。
       * @param powY 纵向幅度。
       * @param time 持续时间（秒）。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.shake(5, 5);
       * </listing>
       */
      
      public function shake(powX:Number = 0, powY:Number = 3, time:Number = 0) : void {}
      /**
       * 【常用】开始持续震屏，直到 endShake().
       * 
       * @param powX 横向幅度。
       * @param powY 纵向幅度。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.startShake(5, 5);
       * </listing>
       */
      
      public function startShake(powX:Number = 0, powY:Number = 3) : void {}
      /**
       * 【常用】结束持续震屏.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.endShake();
       * </listing>
       */
      
      public function endShake() : void {}
      /**
       * 【常用】开启残影.
       * 
       * @param r 红色分量（0~255）。
       * @param g 绿色分量（0~255）。
       * @param b 蓝色分量（0~255）。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.shadow(255, 255, 255);
       * </listing>
       */
      
      public function shadow(r:int = 0, g:int = 0, b:int = 0) : void {}
      /**
       * 【常用】结束残影.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.endShadow();
       * </listing>
       */
      
      public function endShadow() : void {}
      /**
       * 【常用】瞬步特效，在空中和地面时效果不同.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.dash();
       * </listing>
       */
      
      public function dash() : void {}
      /**
       * 【常用】必杀演出（黑幕和特写）.
       * 
       * @param isSuper 是否为超必杀演出。官方说明为拉近镜头，一般只有超必杀（SI）使用。
       * @param face 必杀特写名称，即 defineBishaFace 定义的 id。
       * 
       * @see FighterCtrler#defineBishaFace()
       * @see #endBisha()
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.bisha(false, "特写名称");
       * </listing>
       */
      
      public function bisha(isSuper:Boolean = false, face:String = null) : void {}
      /**
       * 【常用】结束必杀演出.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.endBisha();
       * </listing>
       */
      
      public function endBisha() : void {}
      /**
       * 变身（万解）演出开始.
       * 
       * @param face 特写名称，即 defineBishaFace 定义的 id。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.startWanKai("特写名称");
       * </listing>
       */
      
      public function startWanKai(face:String = null) : void {}
      /**
       * 变身（万解）演出结束.
       * 
       * <p>只在人物处于变身状态时生效。</p>
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.endWanKai();
       * </listing>
       */
      
      public function endWanKai() : void {}
      /**
       * 走路效果：播放脚步声，幽步状态下改为幽步特效.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.walk();
       * </listing>
       */
      
      public function walk() : void {}
      /**
       * 起跳特效.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.jump();
       * </listing>
       */
      
      public function jump() : void {}
      /**
       * 空中跳特效.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.jumpAir();
       * </listing>
       */
      
      public function jumpAir() : void {}
      /**
       * 落地特效.
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.touchFloor();
       * </listing>
       */
      
      public function touchFloor() : void {}
      /**
       * 砸地特效.
       * 
       * @param type 特效类型。
       */
      
      public function hitFloor(type:int) : void {}
      /**
       * 【常用】慢动作.
       * 
       * @param time 持续时间（秒）。
       * 
       * @example
       * <listing version="3.0">
       * parent.$effect_ctrler.slowDown(0.5);
       * </listing>
       */
      
      public function slowDown(time:Number) : void {}
      /**
       * 灵压爆发特效，一般由引擎调用.
       */
      
      public function energyExplode() : void {}
      /**
       * 替身特效，一般由引擎调用.
       */
      
      public function replaceSkill() : void {}
      /**
       * 幽步特效（蓝色残影），一般由引擎调用.
       */
      
      public function ghostStep() : void {}
      /**
       * 结束幽步特效，一般由引擎调用.
       */
      
      public function endGhostStep() : void {}
      /**
       * 人物发光，霸体的发光效果就是它.
       * 
       * @param color 颜色，0xRRGGBB。
       */
      
      public function startGlow(color:uint = 16777215) : void {}
      /**
       * 结束发光.
       */
      
      public function endGlow() : void {}
   }
}
