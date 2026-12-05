package net.play5d.game.bvn.fighter.models
{
   import net.play5d.game.bvn.interfaces.IGameSprite;

   /**
    * 人物（或辅助）的攻击数据仓库，保存所有 defineAction 定义过的 HitVO.
    *
    * <p>人物脚本里通过 <code>$fighter_ctrler.hitModel</code> 访问（辅助是 <code>$assisterCtrler.hitModel</code>）。
    * <code>defineAction(id, obj)</code> 实际上就是调用这里的 <code>addHitVO(id, obj)</code>。</p>
    *
    * <p>用 getHitVO() 取到 HitVO 后可以直接修改它的属性，实现随时间、血量、命中次数变化的攻击效果，
    * 详见指南“动态调整攻击数据”。</p>
    *
    * @see HitVO
    * @see net.play5d.game.bvn.fighter.ctrler.FighterCtrler#hitModel
    *
    * @example
    * 每放一次招1，伤害增加 50
    * <listing version="3.0">
    * parent.$fighter_ctrler.hitModel.getHitVO("zh1").power += 50;
    * </listing>
    */
   public class FighterHitModel
   {

      /**
       * 创建攻击数据仓库，引擎内部使用.
       *
       * @param fighter 仓库的主人，定义的 HitVO 的 owner 都是它。
       */
      public function FighterHitModel(fighter:IGameSprite) {}

      /**
       * 销毁仓库，引擎内部使用.
       */
      public function destory() : void {}

      /**
       * 清空所有攻击数据.
       */
      public function clear() : void {}

      /**
       * 【常用】按 id 取得定义过的 HitVO.
       *
       * <p>返回的是仓库里的原对象，修改它的属性会影响之后所有使用这个 id 的攻击。id 不存在时返回 null，
       * 直接访问属性会报错，不确定时先判断。</p>
       *
       * @param id defineAction 的 id。
       *
       * @return 对应的 HitVO，没有定义时为 null。
       *
       * @example
       * <listing version="3.0">
       * var hv = parent.$fighter_ctrler.hitModel.getHitVO("zh1");
       * if (hv) {
       *     hv.power = 20 + Math.random() * 200;
       * }
       * </listing>
       */
      public function getHitVO(id:String) : HitVO {}

      /**
       * 取得 id 中包含指定文字的所有 HitVO.
       *
       * @param likeId 要包含的文字。
       *
       * @return 符合条件的 HitVO 列表。
       *
       * @example 把所有 id 含 “bs” 的攻击伤害提高 20%
       * <listing version="3.0">
       * var list = parent.$fighter_ctrler.hitModel.getHitVOLike("bs");
       * for (var i = 0; i &lt; list.length; i++) {
       *     list[i].power *= 1.2;
       * }
       * </listing>
       */
      public function getHitVOLike(likeId:String) : Vector.<HitVO> {}

      /**
       * 按攻击框的实例名取得 HitVO.
       *
       * <p>先找 id 等于 name 的；找不到并且 name 含 atm 时，去掉第一个 atm 再找。引擎就是用这个规则把攻击框和攻击定义对应起来的。</p>
       *
       * @param name 攻击框或飞行道具的实例名。
       *
       * @return 对应的 HitVO，没有时为 null。
       */
      public function getHitVOByDisplayName(name:String) : HitVO {}

      /**
       * 新建一个 HitVO 并以 id 保存，等同于 defineAction.
       *
       * <p>同一个 id 再次调用会创建新对象替换旧的。想在战斗中途修改攻击数据时，请用 getHitVO() 改属性，
       * 不要重新调用：已经被引擎缓存的攻击帧可能还在使用旧对象，新对象的 powerRate 也会变回 1。</p>
       *
       * @param id 攻击 id。
       * @param obj 攻击参数，见 HitVO。
       */
      public function addHitVO(id:String, obj:Object) : void {}

      /**
       * 把所有已定义 HitVO 的 powerRate 设为同一个值.
       *
       * <p>引擎在人物的攻击倍率变化时调用（例如闯关模式关卡设置的 attackRate）。</p>
       *
       * @param v 攻击力倍率。
       */
      public function setPowerRate(v:Number) : void {}
   }
}
