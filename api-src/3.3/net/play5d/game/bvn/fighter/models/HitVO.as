

package net.play5d.game.bvn.fighter.models
{
   import flash.geom.Rectangle;
   import net.play5d.game.bvn.interfaces.IGameSprite;
   import net.play5d.kyo.utils.KyoUtils;

   /**
    * 一次攻击的判定数据.
    *
    * <p>人物脚本里调用 <code>$fighter_ctrler.defineAction(id, obj)</code> 时，引擎会用 obj 创建一个 HitVO，
    * obj 里的字段会逐个写入同名属性。所以下面这些属性就是 defineAction 第二个参数能填的全部字段。</p>
    *
    * <p>人物作者通常只需要填 power、hitType、hitx、hity、hurtTime、hurtType、isBreakDef 这七个，
    * 其余属性由引擎设置。</p>
    *
    * <p><b>注意：</b>3.3 的 HitVO 没有 isReal、isApplyG 等字段，部分其他版本的写法在 3.3 里不会生效。</p>
    *
    * <p>定义好的 HitVO 保存在 <code>$fighter_ctrler.hitModel</code> 里，可以随时用
    * <code>hitModel.getHitVO(id)</code> 取出来修改属性，做出伤害成长、随机伤害、按血量变化等效果，
    * 详见指南“动态调整攻击数据”。</p>
    *
    * @see FighterHitModel
    * @see net.play5d.game.bvn.fighter.ctrler.FighterCtrler#defineAction()
    * @see net.play5d.game.bvn.data.HitType
    *
    * @example
    * 普攻
    * <listing version="3.0">
    * $fighter_ctrler.defineAction("k1", {power:40, hitType:1, hitx:3, hity:0, hurtTime:300, hurtType:0, isBreakDef:false});
    * </listing>
    *
    * 把对手打飞的必杀
    * <listing version="3.0">
    * $fighter_ctrler.defineAction("bs", {power:230, hitType:5, hitx:10, hity:-5, hurtTime:0, hurtType:1, isBreakDef:false});
    * </listing>
    *
    * 摔（投技）
    * <listing version="3.0">
    * $fighter_ctrler.defineAction("sh1", {power:60, hitType:11, hitx:0, hity:0, hurtTime:1000, hurtType:0, isBreakDef:true});
    * </listing>
    *
    * 在招1的出招帧上动态修改：每放一次伤害增加 50
    * <listing version="3.0">
    * parent.$fighter_ctrler.hitModel.getHitVO("zh1").power += 50;
    * </listing>
    */
   public class HitVO
   {


      /**
       * 攻击 id，即 defineAction 的第一个参数.
       *
       * <p>由引擎设置，不需要在 obj 里填。id 用来匹配攻击框的实例名（实例名等于 id，或去掉 atm 后等于 id），
       * 也决定是否算作必杀，见 isBisha()。</p>
       *
       * @see #isBisha()
       */
      public var id:String;

      /**
       * 发出这次攻击的对象（人物、飞行道具、攻击物或辅助）.
       *
       * <p>由引擎设置。hitx 的方向就是按 owner 的朝向翻转的。</p>
       *
       * <p>通过 defineAction 定义的 HitVO，owner 就是人物主体（FighterMain）。3.3 里人物主体的大部分访问途径都是私有的，
       * 所以可以借这个属性取得人物主体：定义一个不使用的攻击，再读它的 owner。</p>
       *
       * @example 取得人物主体
       * <listing version="3.0">
       * // 在主时间轴定义一个不会实际使用的攻击
       * defineAction("__self__", null);
       * var $self_main = $fighter_ctrler.hitModel.getHitVO("__self__").owner;
       * </listing>
       */
      public var owner:IGameSprite;

      /**
       * 【常用】攻击力.
       *
       * <p>实际伤害为 power × powerRate（见 getDamage()）。命中时还会影响：</p>
       * <ul>
       * <li>对手直接受击：扣除全部伤害。</li>
       * <li>对手防住：扣除伤害的 5%，并消耗对手伤害 1/5 的能量（最多 50）。能量不够时被破防。</li>
       * <li>对手霸体：普通霸体扣除 65% 伤害，金霸扣除 30%。</li>
       * <li>攻击方命中人物时回气 power × 0.17，单次最多 15；必杀（见 isBisha()）命中不回气。</li>
       * </ul>
       *
       * @default 0
       */
      public var power:Number = 0;

      /**
       * 攻击力倍率.
       *
       * <p>由引擎统一设置（例如按人物的攻击倍率），人物脚本一般不用填。</p>
       *
       * @default 1
       *
       * @see #getDamage()
       */
      public var powerRate:Number = 1;

      /**
       * 【常用】打击类型.
       *
       * <p>决定命中时的打击特效和音效，取值见 HitType：1 砍、2 打、3 打（重击）、4 魔法、5 魔法（重击）、
       * 6 砍（重击）、7 火、8 冰、9 电、10 石化、11 抓。</p>
       *
       * <ul>
       * <li>重击类型（见 HitType.isHeavy()）让对手受击时播放受伤语音。</li>
       * <li>为 1（砍）时，hurtTime 小于 100 会被提高到 100。</li>
       * <li>为 11 并且 isBreakDef 为 true 时视为摔技，无视防御，见 isCatch()。</li>
       * </ul>
       *
       * @default 1
       *
       * @see net.play5d.game.bvn.data.HitType
       */
      public var hitType:int = 1;

      /**
       * 【常用】是否破防.
       *
       * <ul>
       * <li>对手防住时固定消耗 90 能量，能量不够就会被破防。</li>
       * <li>和 hitType 11 一起使用时视为摔技，直接无视防御。</li>
       * <li>打在普通霸体上时，击退速度加倍，并消耗对手等同伤害的能量。</li>
       * </ul>
       *
       * @default false
       *
       * @see #isCatch()
       */
      public var isBreakDef:Boolean = false;

      /**
       * 【常用】命中后对手获得的 x 方向速度.
       *
       * <p>按攻击方（owner）的朝向翻转：正数把对手往攻击方面前推。</p>
       *
       * @default 0
       */
      public var hitx:Number = 0;

      /**
       * 【常用】命中后对手获得的 y 方向速度，负数向上.
       *
       * <p>对手在地面且 hity 小于 0 时，引擎会额外再加 -6，把对手打离地面；对手在空中且 hity 小于等于 0 时，额外加 -3。</p>
       *
       * @default 0
       */
      public var hity:Number = 0;

      /**
       * 【常用】硬直时间（毫秒）.
       *
       * <ul>
       * <li>普通受击（hurtType 为 0）时，对手的硬直帧数约为 hurtTime ÷ 1000 × 30 + 3，最少 4 帧。</li>
       * <li>对手防住时，防御硬直约为 hurtTime ÷ 1000 × 游戏帧率 ÷ 5，限制在 5 到 10 帧之间。</li>
       * <li>击飞（hurtType 为 1）时不使用这个值，一般填 0。</li>
       * <li>hitType 为 1 时最少 100。</li>
       * </ul>
       *
       * @default 300
       */
      public var hurtTime:Number = 300;

      /**
       * 【常用】受击方式.
       *
       * <p>0 为普通受击：对手播放“被打”，进入硬直（状态 21）。1 为击飞：对手播放“击飞”流程（状态 22），
       * 落地后倒地、起身。</p>
       *
       * @default 0
       *
       * @see net.play5d.game.bvn.fighter.FighterActionState
       */
      public var hurtType:int = 0;

      /**
       * 是否检查防御方向.
       *
       * <p>为 true 时，对手背对攻击方防御会防不住；为 false 时，对手从任何方向都能防住。</p>
       *
       * @default true
       */
      public var checkDirect:Boolean = true;

      /**
       * 本次攻击当前的判定范围.
       *
       * <p>由引擎每帧根据攻击框计算，人物脚本不需要设置。</p>
       */
      public var currentArea:Rectangle;

      /**
       * 创建 HitVO.
       *
       * <p>人物脚本一般不直接创建，而是通过 defineAction 定义。</p>
       *
       * @param o 初始字段，写入同名属性。
       */
      public function HitVO(o:Object = null) {}

      /**
       * 复制一份相同的 HitVO.
       *
       * @return 新的 HitVO。
       */
      public function clone() : HitVO {}

      /**
       * 是否算作必杀攻击.
       *
       * <p>只看 id：id 里含有 <code>bs</code> 就算必杀（<code>sbs</code>、<code>cbs</code>、<code>kbs</code> 也都含有 bs）。
       * 所以普通招式的 id 里不要出现 bs 这两个字母。</p>
       *
       * <p>必杀攻击的区别：命中时攻击方不回气；可以打破普通霸体（金霸除外）；得分翻倍。</p>
       *
       * @return id 含 bs 时返回 true。
       */
      public function isBisha() : Boolean {}

      /**
       * 是否为摔技.
       *
       * <p>hitType 为 11 并且 isBreakDef 为 true 时返回 true。摔技无视防御，也能打破普通霸体（金霸除外）。</p>
       *
       * @return 是摔技时返回 true。
       */
      public function isCatch() : Boolean {}

      /**
       * 计算实际伤害.
       *
       * @return power × powerRate，取整。
       */
      public function getDamage() : int {}
   }
}
