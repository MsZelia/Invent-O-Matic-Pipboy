package
{
   import Shared.AS3.BSScrollingListEntry;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import scaleform.gfx.TextFieldEx;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol300")]
   public class PipBoyInvListEntry extends BSScrollingListEntry
   {
      
      private static const TEXT_PADDING:Number = 15;
      
      private static const ICON_OFFSET:Number = 10;
      
      public var EquipIcon_mc:MovieClip;
      
      public var FavIcon_mc:MovieClip;
      
      public var SearchIcon_mc:MovieClip;
      
      public var questItemIcon_mc:MovieClip;
      
      public var SetBonusIcon_mc:MovieClip;
      
      public var ItemLockIcon_mc:MovieClip;
      
      private var m_BaseTextFieldWidth:*;
      
      public function PipBoyInvListEntry()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2,2,this.frame3,3,this.frame4);
         this.m_BaseTextFieldWidth = textField.width;
      }
      
      override public function SetEntryText(param1:Object, param2:String) : *
      {
         var _loc3_:String = param1.CanEquip ? "" : "CantEquip";
         gotoAndStop(selected ? "selected" + _loc3_ : "unselected" + _loc3_);
         TextFieldEx.setTextAutoSize(textField,TextFieldEx.TEXTAUTOSZ_SHRINK);
         textField.text = param1.Name;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc6_:* = GlobalFunc.BuildStarsGlyphString(param1);
         if(this.FavIcon_mc != null)
         {
            this.FavIcon_mc.gotoAndStop(selected ? "selected" : "unselected");
            this.FavIcon_mc.visible = param1.IsFavorited > 0;
            if(_loc5_ > 0)
            {
               _loc4_ += this.FavIcon_mc.width / 2 + ICON_OFFSET;
            }
            _loc5_++;
         }
         if(this.SearchIcon_mc != null)
         {
            this.SearchIcon_mc.gotoAndStop(selected ? "selected" : "unselected");
            this.SearchIcon_mc.visible = param1.IsTaggedForSearch;
            if(_loc5_ > 0)
            {
               _loc4_ += this.SearchIcon_mc.width / 2 + ICON_OFFSET;
            }
         }
         if(this.questItemIcon_mc != null)
         {
            this.questItemIcon_mc.gotoAndStop(selected ? "selected" : "unselected");
            this.questItemIcon_mc.visible = param1.IsQuestItem;
            if(_loc5_ > 0)
            {
               _loc4_ += this.questItemIcon_mc.width / 2 + ICON_OFFSET;
            }
         }
         if(this.SetBonusIcon_mc != null)
         {
            this.SetBonusIcon_mc.gotoAndStop(selected ? "selected" : "unselected");
            this.SetBonusIcon_mc.visible = param1.isSetItem;
            if(this.SetBonusIcon_mc.visible == true)
            {
               this.SetBonusIcon_mc.gotoAndStop(Boolean(param1.isSetBonusActive) && param1.EquipState > 0 ? "active" : "inactive");
            }
            if(_loc5_ > 0)
            {
               _loc4_ += this.SetBonusIcon_mc.width / 2 + ICON_OFFSET;
            }
         }
         textField.width = this.m_BaseTextFieldWidth - _loc4_;
         if(_loc6_.length > 0)
         {
            textField.appendText(_loc6_);
            this.TruncateSingleLineLegendary(textField,_loc6_.length > 0 ? int(_loc6_.length - 1) : 0,GlobalFunc.MAX_TRUNCATED_TEXT_LENGTH);
         }
         else
         {
            GlobalFunc.SetText(textField,textField.text,false,false,true);
         }
         if(param1.Count != 1 || param1.formID != null)
         {
            textField.appendText(" (" + param1.Count + ")");
         }
         if(param1.Time != -1)
         {
            textField.appendText(" [" + GlobalFunc.LocalizeFormattedString("$TimeAgo",GlobalFunc.ShortTimeStringMinutes(param1.Time)) + "]");
         }
         GlobalFunc.SetText(textField,textField.text,false);
         var _loc7_:Number = this.textField.getLineMetrics(0).width + this.textField.x + TEXT_PADDING;
         if(this.ItemLockIcon_mc != null)
         {
            this.ItemLockIcon_mc.visible = param1.IsTransferLocked;
            if(this.ItemLockIcon_mc.visible)
            {
               this.ItemLockIcon_mc.gotoAndStop(Boolean(param1.IsTransferLocked) && param1.EquipState > 0 ? "isEquipped" : "isUnequipped");
            }
         }
         if(this.EquipIcon_mc != null)
         {
            this.EquipIcon_mc.visible = param1.EquipState > 0 && !this.ItemLockIcon_mc.visible;
         }
         if(this.FavIcon_mc != null && this.FavIcon_mc.visible)
         {
            this.FavIcon_mc.x = _loc7_;
            _loc7_ += this.FavIcon_mc.width / 2 + ICON_OFFSET;
         }
         if(this.SearchIcon_mc != null && this.SearchIcon_mc.visible)
         {
            this.SearchIcon_mc.x = _loc7_;
            _loc7_ += this.SearchIcon_mc.width / 2 + ICON_OFFSET;
         }
         if(this.questItemIcon_mc != null && this.questItemIcon_mc.visible)
         {
            this.questItemIcon_mc.x = _loc7_;
         }
         if(this.SetBonusIcon_mc != null && this.SetBonusIcon_mc.visible)
         {
            this.SetBonusIcon_mc.x = _loc7_;
         }
      }
      
      public function TruncateSingleLineLegendary(param1:TextField, param2:int, param3:int) : *
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(param1.text.length > param3)
         {
            _loc4_ = param1.text.length - param3;
            _loc5_ = param1.text.substr(0,param1.text.length - param2);
            _loc6_ = param1.text.substr(param1.text.length - param2,param2);
            param1.text = _loc5_;
            param1.replaceText(param1.length - _loc4_ - param2,param1.length,"…");
            param1.appendText(_loc6_);
         }
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
      
      internal function frame3() : *
      {
         stop();
      }
      
      internal function frame4() : *
      {
         stop();
      }
   }
}

