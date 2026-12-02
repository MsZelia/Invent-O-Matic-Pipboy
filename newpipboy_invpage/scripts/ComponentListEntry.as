package
{
   import Shared.AS3.BSScrollingListEntry;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import scaleform.gfx.TextFieldEx;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol306")]
   public class ComponentListEntry extends BSScrollingListEntry
   {
      
      private static const TEXT_PADDING:Number = 15;
      
      private static const ICON_OFFSET:Number = 10;
      
      public var EquipIcon_mc:MovieClip;
      
      public var SearchIcon_mc:MovieClip;
      
      private var m_BaseTextFieldWidth:*;
      
      public function ComponentListEntry()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
         this.m_BaseTextFieldWidth = textField.width;
         TextFieldEx.setTextAutoSize(textField,TextFieldEx.TEXTAUTOSZ_SHRINK);
      }
      
      override public function SetEntryText(param1:Object, param2:String) : *
      {
         var _loc3_:String = param1.canEquip ? "" : "CantEquip";
         gotoAndStop(selected ? "selected" + _loc3_ : "unselected" + _loc3_);
         textField.text = param1.text;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(this.SearchIcon_mc != null)
         {
            this.SearchIcon_mc.gotoAndStop(selected ? "selected" : "unselected");
            this.SearchIcon_mc.visible = param1.taggedForSearch;
            if(_loc5_ > 0)
            {
               _loc4_ += this.SearchIcon_mc.width / 2 + ICON_OFFSET;
            }
         }
         textField.width = this.m_BaseTextFieldWidth - _loc4_;
         GlobalFunc.SetText(textField,textField.text,false,false,true);
         if(param1.count != 1 || param1.componentFormID != null)
         {
            textField.appendText(" (" + param1.count + ")");
         }
         GlobalFunc.SetText(textField,textField.text,false);
         var _loc6_:Number = this.textField.getLineMetrics(0).width + this.textField.x + TEXT_PADDING;
         if(this.EquipIcon_mc != null)
         {
            this.EquipIcon_mc.visible = param1.EquipState > 0;
         }
         if(this.SearchIcon_mc != null && this.SearchIcon_mc.visible)
         {
            this.SearchIcon_mc.x = _loc6_;
            _loc6_ += this.SearchIcon_mc.width / 2 + ICON_OFFSET;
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
   }
}

