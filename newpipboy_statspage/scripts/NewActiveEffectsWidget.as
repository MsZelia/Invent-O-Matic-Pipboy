package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol216")]
   public class NewActiveEffectsWidget extends MovieClip
   {
      
      public var IconBackground_mc:MovieClip;
      
      public var Icon_mc:MovieClip;
      
      public var TimerIcon_mc:MovieClip;
      
      public var EffectsBackground_mc:MovieClip;
      
      public var EntryHolder_mc:MovieClip;
      
      public var IconText_tf:TextField;
      
      public var PlusMinus_tf:TextField;
      
      private const ICON_SCALE:Number = 0.9;
      
      private const EFFECT_BG_SPACING:Number = 23;
      
      private var m_EffectType:String;
      
      private var m_ShowingEffects:Boolean;
      
      private var m_ShowingTimer:Boolean;
      
      private var m_EntryClips:Vector.<NewActiveEffectsEntry>;
      
      private var m_OriginalHeight:Number;
      
      public function NewActiveEffectsWidget()
      {
         super();
         this.m_ShowingEffects = true;
         this.m_ShowingTimer = false;
         this.m_EntryClips = new Vector.<NewActiveEffectsEntry>();
         this.IconText_tf.visible = false;
         this.m_OriginalHeight = this.height;
      }
      
      public function set EffectType(param1:String) : void
      {
         this.m_EffectType = param1;
      }
      
      public function set showingEffects(param1:Boolean) : *
      {
         this.m_ShowingEffects = param1;
      }
      
      public function set showingTimer(param1:Boolean) : *
      {
         this.m_ShowingTimer = param1;
      }
      
      public function set percentage(param1:String) : *
      {
         this.IconText_tf.text = param1;
         this.IconText_tf.visible = param1 != "";
      }
      
      public function SetWidgetInfo(param1:Array) : void
      {
         var _loc4_:Object = null;
         var _loc5_:NewActiveEffectsEntry = null;
         this.m_EntryClips.splice(0,this.m_EntryClips.length);
         while(this.EntryHolder_mc.numChildren > 0)
         {
            this.EntryHolder_mc.removeChildAt(0);
         }
         this.m_ShowingTimer = false;
         var _loc2_:String = "";
         var _loc3_:Number = 0;
         if(Boolean(param1) && this.m_ShowingEffects)
         {
            for each(_loc4_ in param1)
            {
               if(_loc4_.IconType == this.m_EffectType)
               {
                  _loc5_ = new NewActiveEffectsEntry();
                  this.m_ShowingTimer = _loc4_.TimeRemainingLabel != "";
                  this.IconText_tf.visible = _loc4_.IconLabel != "";
                  this.IconText_tf.text = _loc4_.IconLabel;
                  _loc5_.y = _loc3_;
                  _loc5_.SetEffects(_loc4_.EffectEntriesA,_loc4_.Name,_loc4_.TimeRemainingLabel);
                  this.EntryHolder_mc.addChild(_loc5_);
                  _loc3_ += _loc5_.height;
               }
            }
            this.EffectsBackground_mc.height = this.EntryHolder_mc.height + this.EFFECT_BG_SPACING;
            this.IconBackground_mc.height = this.EffectsBackground_mc.height;
         }
         else
         {
            this.EffectsBackground_mc.height = this.EntryHolder_mc.height;
            this.IconBackground_mc.height = this.m_OriginalHeight;
         }
         if(this.IconText_tf.visible)
         {
            this.Icon_mc.scaleX = this.Icon_mc.scaleY = this.ICON_SCALE;
            this.Icon_mc.y -= 10;
            this.IconText_tf.y = this.Icon_mc.y + this.Icon_mc.height + 15;
         }
         this.Icon_mc.gotoAndStop(this.m_EffectType);
         this.EffectsBackground_mc.visible = this.m_ShowingEffects;
         this.EntryHolder_mc.visible = this.m_ShowingEffects;
         this.TimerIcon_mc.visible = this.m_ShowingTimer;
         this.PlusMinus_tf.visible = !this.m_ShowingEffects;
      }
   }
}

