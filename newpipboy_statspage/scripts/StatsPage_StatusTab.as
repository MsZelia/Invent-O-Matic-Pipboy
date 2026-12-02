package
{
   import Shared.AS3.*;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol260")]
   public class StatsPage_StatusTab extends IPipBoyTab
   {
      
      private static const EFFECT_SPACING:Number = 10;
      
      private static const INTERSTITIAL:Number = 20;
      
      private static const PIPBOY_WIDTH:Number = 876;
      
      private static const MAX_SIMPLE_EFFECTS:uint = 6;
      
      public var Name_tf:TextField;
      
      public var Head_Meter:Pipboy_Meter;
      
      public var Torso_Meter:Pipboy_Meter;
      
      public var LArm_Meter:Pipboy_Meter;
      
      public var RArm_Meter:Pipboy_Meter;
      
      public var LLeg_Meter:Pipboy_Meter;
      
      public var RLeg_Meter:Pipboy_Meter;
      
      public var DMGWidget_mc:Stats_DMGDRWidget;
      
      public var DRWidget_mc:Stats_DMGDRWidget;
      
      public var ActiveEffects_mc:MovieClip;
      
      public var ActiveEffects_HideRect:MovieClip;
      
      public var ActiveEffects_MaskRect:MovieClip;
      
      public var ConditionBoyBase_mc:MovieClip;
      
      public var ConditionBoy_mc:ConditionBoy;
      
      private var m_Data:Object;
      
      private var m_ShownEffectIconTypes:Array = new Array();
      
      public function StatsPage_StatusTab()
      {
         super();
         TabIndex = NewPipBoyShared.STATS_TAB_STATUS;
         this.ConditionBoy_mc = this.ConditionBoyBase_mc.ConditionBoy_mc;
         this.ConditionBoy_mc.isMenuInstance = true;
      }
      
      public function setSharedInfo(param1:*) : void
      {
         this.Torso_Meter.SetMeter(param1.CurrentHP,0,param1.MaxHP);
      }
      
      override public function processProvider(param1:Object, param2:uint) : void
      {
         this.m_Data = param1;
         this.setDisplay();
      }
      
      override public function OnEntry() : void
      {
         stage.focus = this;
      }
      
      private function setDisplay() : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc6_:NewActiveEffectsWidget = null;
         this.setName(this.m_Data.baseName,this.m_Data.prefix,this.m_Data.suffix);
         while(this.ActiveEffects_mc.numChildren > 0)
         {
            this.ActiveEffects_mc.removeChildAt(0);
         }
         this.m_ShownEffectIconTypes = new Array();
         var _loc1_:Number = 0;
         for each(_loc2_ in this.m_Data.ActiveEffects)
         {
            if(this.m_ShownEffectIconTypes.indexOf(_loc2_.type) == -1 && this.ActiveEffects_mc.numChildren < MAX_SIMPLE_EFFECTS)
            {
               _loc6_ = new NewActiveEffectsWidget();
               _loc6_.showingEffects = false;
               _loc6_.showingTimer = _loc2_.hasDuration;
               _loc6_.percentage = _loc2_.percentage;
               _loc6_.EffectType = _loc2_.type;
               _loc6_.SetWidgetInfo(this.m_Data.ActiveEffects);
               switch(_loc2_.plusMinus)
               {
                  case -1:
                     GlobalFunc.SetText(_loc6_.PlusMinus_tf,"( - )",false);
                     break;
                  case 1:
                     GlobalFunc.SetText(_loc6_.PlusMinus_tf,"( + )",false);
                     break;
                  default:
                     GlobalFunc.SetText(_loc6_.PlusMinus_tf,"",false);
               }
               this.m_ShownEffectIconTypes.push(_loc2_.type);
               this.ActiveEffects_mc.addChild(_loc6_);
               _loc6_.y = _loc1_;
               _loc1_ += _loc6_.height + EFFECT_SPACING;
            }
         }
         this.Head_Meter.SetMeter(this.m_Data.HeadHealthCurrent,0,100);
         this.LArm_Meter.SetMeter(this.m_Data.LeftArmHealthCurrent,0,100);
         this.RArm_Meter.SetMeter(this.m_Data.RightArmHealthCurrent,0,100);
         this.LLeg_Meter.SetMeter(this.m_Data.LeftLegHealthCurrent,0,100);
         this.RLeg_Meter.SetMeter(this.m_Data.RightLegHealthCurrent,0,100);
         this.ConditionBoy_mc.SetData(this.m_Data.ConditionBoy);
         _loc3_ = this.m_Data.DamageTypes;
         if(_loc3_)
         {
            this.DMGWidget_mc.redraw(true,[_loc3_.Physical,_loc3_.Poison,_loc3_.Fire,_loc3_.Energy,_loc3_.Frost,_loc3_.Rad,_loc3_.Bleed]);
         }
         var _loc4_:Object = this.m_Data.ResistTypes;
         if(_loc4_)
         {
            this.DRWidget_mc.redraw(false,[_loc4_.Physical,_loc4_.Poison,_loc4_.Fire,_loc4_.Energy,_loc4_.Frost,_loc4_.Rad,_loc4_.Bleed]);
         }
         var _loc5_:Number = (PIPBOY_WIDTH - (this.DMGWidget_mc.width + this.DRWidget_mc.width + INTERSTITIAL)) / 2;
         this.DMGWidget_mc.x = _loc5_;
         this.DRWidget_mc.x = this.DMGWidget_mc.x + this.DMGWidget_mc.width + INTERSTITIAL;
      }
      
      private function setName(param1:String, param2:String, param3:String) : void
      {
         this.Name_tf.text = param1;
         if(param2 != "" || param3 != "")
         {
            this.Name_tf.appendText(GlobalFunc.CUSTOM_TITLE_DIVIDER);
            if(param2 != "")
            {
               this.Name_tf.appendText(" " + param2);
            }
            if(param3 != "")
            {
               this.Name_tf.appendText(" " + param3);
            }
         }
         GlobalFunc.TruncateSingleLineText(this.Name_tf);
      }
   }
}

