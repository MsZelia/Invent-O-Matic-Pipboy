package
{
   import Shared.AS3.Events.CustomEvent;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol314")]
   public class StatsPage_EffectsTab extends IPipBoyTab
   {
      
      private static const EFFECT_SPACING:Number = 3;
      
      private static const HEIGHT_OFFSET:Number = 50;
      
      private static const SCROLL_AMOUNT:Number = 50;
      
      public var ActiveEffects_mc:MovieClip;
      
      public var ScrollDown_mc:MovieClip;
      
      public var ScrollUp_mc:MovieClip;
      
      public var HideRect_mc:MovieClip;
      
      public var MaskRect_mc:MovieClip;
      
      private var m_EffectClips:Vector.<NewActiveEffectsWidget>;
      
      private var m_ShowingEffects:Boolean;
      
      private var m_EffectOrigY:Number;
      
      public function StatsPage_EffectsTab()
      {
         super();
         this.m_EffectClips = new Vector.<NewActiveEffectsWidget>();
         this.m_EffectOrigY = this.ActiveEffects_mc.y;
         TabIndex = NewPipBoyShared.STATS_TAB_EFFECTS;
         addEventListener(MouseEvent.MOUSE_WHEEL,this.onMouseWheel);
      }
      
      override public function processProvider(param1:Object, param2:uint) : void
      {
         var _loc3_:String;
         var _loc4_:Number;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         stage.focus = this;
         this.m_EffectClips.forEach(this.removeActiveEffectsWidget);
         this.m_EffectClips.splice(0,this.m_EffectClips.length);
         param1.EffectsA.sortOn(["IconType","Name"]);
         _loc3_ = "";
         _loc4_ = 0;
         for each(_loc5_ in param1.EffectsA)
         {
            if(_loc5_.IconType != _loc3_)
            {
               _loc6_ = new NewActiveEffectsWidget();
               _loc6_.showingEffects = true;
               _loc6_.EffectType = _loc5_.IconType;
               _loc6_.SetWidgetInfo(param1.EffectsA);
               this.m_EffectClips.push(_loc6_);
               this.ActiveEffects_mc.addChild(_loc6_);
               _loc6_.y = _loc4_;
               _loc4_ += _loc6_.height + EFFECT_SPACING;
               _loc3_ = _loc5_.IconType;
            }
         }
         this.ScrollActiveEffects(0);
         try
         {
            stage.dispatchEvent(new CustomEvent("IOMPipboyEFFECTSChange",{"EffectsA":param1.EffectsA}));
         }
         catch(e:*)
         {
         }
      }
      
      private function removeActiveEffectsWidget(param1:NewActiveEffectsWidget) : void
      {
         this.ActiveEffects_mc.removeChild(param1);
      }
      
      private function onMouseWheel(param1:MouseEvent) : void
      {
         if(param1.delta > 0)
         {
            this.ScrollActiveEffects(HEIGHT_OFFSET);
         }
         else if(param1.delta < 0)
         {
            this.ScrollActiveEffects(-HEIGHT_OFFSET);
         }
         param1.stopPropagation();
      }
      
      private function ScrollActiveEffects(param1:Number) : void
      {
         var _loc2_:Number = this.ActiveEffects_mc.y;
         var _loc3_:Number = this.ActiveEffects_mc.height - this.HideRect_mc.height;
         _loc3_ += HEIGHT_OFFSET;
         _loc3_ = Math.max(0,_loc3_);
         var _loc4_:Number = this.ActiveEffects_mc.y + param1;
         _loc4_ = Math.min(_loc4_,this.m_EffectOrigY);
         _loc4_ = Math.max(_loc4_,this.m_EffectOrigY - _loc3_);
         this.ActiveEffects_mc.y = _loc4_;
         this.CheckScroll();
         if(_loc2_ != this.ActiveEffects_mc.y)
         {
            GlobalFunc.PlayMenuSound(GlobalFunc.MENU_SOUND_FOCUS_CHANGE);
         }
      }
      
      private function CheckScroll() : *
      {
         var _loc1_:* = false;
         var _loc2_:* = false;
         if(this.ActiveEffects_mc.height + HEIGHT_OFFSET > this.HideRect_mc.height)
         {
            _loc1_ = this.ActiveEffects_mc.y < this.m_EffectOrigY;
            _loc2_ = this.m_EffectOrigY + this.HideRect_mc.height < this.ActiveEffects_mc.y + this.ActiveEffects_mc.height + HEIGHT_OFFSET;
         }
         this.ScrollUp_mc.visible = _loc1_;
         this.ScrollDown_mc.visible = _loc2_;
      }
      
      override public function ProcessUserEvent(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:* = param1 == "Up";
         var _loc4_:* = param1 == "Down";
         if(_loc3_ || _loc4_)
         {
            this.ScrollActiveEffects(_loc3_ ? SCROLL_AMOUNT : -SCROLL_AMOUNT);
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      override public function ProcessRightThumbstickInput(param1:uint) : Boolean
      {
         switch(param1)
         {
            case NewPipBoyShared.DIRECTION_UP:
               this.ScrollActiveEffects(SCROLL_AMOUNT);
               break;
            case NewPipBoyShared.DIRECTION_DOWN:
               this.ScrollActiveEffects(-SCROLL_AMOUNT);
         }
         return true;
      }
   }
}

