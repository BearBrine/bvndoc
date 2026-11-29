---
layout: home

hero:
  name: BVN API 文档
  text: 死神vs火影 人物制作 AS3 接口
  tagline: 以 3.3 版本为主，覆盖人物、辅助、飞行道具和攻击物能用到的类、方法与参数
  actions:
    - theme: brand
      text: 从人物 SWF 结构开始
      link: /guide/fighter-swf
    - theme: alt
      text: 3.3 API 参考
      link: /api/3.3/
    - theme: alt
      text: 全部类与成员
      link: /api/3.3/all

features:
  - title: $mc_ctrler
    details: 动作流程控制。纽带、移动、阻力、霸体、飞行道具、攻击物都在这里。
    link: /api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterMcCtrler
  - title: $fighter_ctrler
    details: 人物级控制。属性、defineAction、音效、瞬移到对手、判断对手状态。
    link: /api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterCtrler
  - title: $effect_ctrler
    details: 画面和音效。闪光、震屏、残影、慢动作、必杀演出。
    link: /api/3.3/net.play5d.game.bvn.fighter.ctrler/FighterEffectCtrl
  - title: 攻击定义
    details: defineAction 的参数、hitType 打击类型、攻击框命名规则。
    link: /guide/define-action
  - title: 帧标签与实例名
    details: 引擎会跳转到哪些帧、哪些实例名有特殊含义。
    link: /guide/frame-labels
  - title: 搜索
    details: 按 Ctrl + K 全文搜索，中文、方法名、驼峰片段都能搜。也可以在“全部类与成员”里按名字过滤。
    link: /api/3.3/all
---
