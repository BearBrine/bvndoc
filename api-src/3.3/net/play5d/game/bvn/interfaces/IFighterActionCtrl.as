

package net.play5d.game.bvn.interfaces
{
   public interface IFighterActionCtrl
   {
      
      
      /**
       * 安装输入控制器后的初始化入口。FighterMain.setActionCtrl 会调用它。
       */
      function initlize() : void;
      
      /**
       * 在人物操作检查前更新输入。幽步进行中 FighterMcCtrler.render 会提前返回，不能当作全局时钟。
       */
      function render() : void;
      
      /**
       * 动画刻的输入更新回调，与 render 分开调用。
       */
      function renderAnimate() : void;
      
      function destory() : void;
      
      function enabled() : Boolean;
      
      function moveLEFT() : Boolean;
      
      function moveRIGHT() : Boolean;
      
      function defense() : Boolean;
      
      function attack() : Boolean;
      
      function jump() : Boolean;
      
      function jumpQuick() : Boolean;
      
      function jumpDown() : Boolean;
      
      function dash() : Boolean;
      
      function dashJump() : Boolean;
      
      function skill1() : Boolean;
      
      function skill2() : Boolean;
      
      function zhao1() : Boolean;
      
      function zhao2() : Boolean;
      
      function zhao3() : Boolean;
      
      function catch1() : Boolean;
      
      function catch2() : Boolean;
      
      function bisha() : Boolean;
      
      function bishaUP() : Boolean;
      
      function bishaSUPER() : Boolean;
      
      function assist() : Boolean;
      
      function specailSkill() : Boolean;
      
      function attackAIR() : Boolean;
      
      function skillAIR() : Boolean;
      
      function bishaAIR() : Boolean;
      
      function waiKai() : Boolean;
      
      function waiKaiW() : Boolean;
      
      function waiKaiS() : Boolean;
      
      function ghostStep() : Boolean;
      
      function ghostJump() : Boolean;
      
      function ghostJumpDown() : Boolean;
   }
}
