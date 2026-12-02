package
{
   import Shared.AS3.BSScrollingList;
   import Shared.GlobalFunc;
   import flash.events.Event;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol275")]
   public class StatsPage_CollectionsTab extends IPipBoyTab
   {
      
      private static const SPACING:uint = 10;
      
      public var List_mc:BSScrollingList;
      
      public var Description_tf:TextField;
      
      public var Capacity_tf:TextField;
      
      public function StatsPage_CollectionsTab()
      {
         super();
         TabIndex = NewPipBoyShared.STATS_TAB_COLLECTIONS;
         this.List_mc.listEntryClass_Inspectable = "CollectionsListEntry";
         this.List_mc.numListItems_Inspectable = 12;
         this.List_mc.addEventListener(BSScrollingList.SELECTION_CHANGE,this.onSelectionChange);
         this.List_mc.enableScrollWrap = true;
      }
      
      override public function processProvider(param1:Object, param2:uint) : void
      {
         this.List_mc.entryList = param1.CollectionsA;
         this.List_mc.InvalidateData();
         this.List_mc.selectedIndex = 0;
      }
      
      override public function SetPlatform(param1:uint, param2:Boolean, param3:uint, param4:uint) : void
      {
         this.List_mc.SetPlatform(param1,param2,param3,param4);
      }
      
      override public function OnEntry() : void
      {
         stage.focus = this.List_mc;
      }
      
      private function onSelectionChange(param1:Event) : void
      {
         var _loc2_:Object = this.List_mc.selectedEntry;
         this.Description_tf.text = _loc2_.Description;
         this.Capacity_tf.text = _loc2_.CapacityText;
         this.Capacity_tf.y = this.Description_tf.y + this.Description_tf.textHeight + SPACING;
         GlobalFunc.PlayMenuSound(GlobalFunc.MENU_SOUND_FOCUS_CHANGE);
      }
   }
}

