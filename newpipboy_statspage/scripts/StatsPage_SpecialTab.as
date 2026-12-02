package
{
   import Shared.AS3.BSScrollingList;
   import Shared.GlobalFunc;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol279")]
   public class StatsPage_SpecialTab extends IPipBoyTab
   {
      
      public var List_mc:BSScrollingList;
      
      public var Description_tf:TextField;
      
      public var VBHolder_mc:MovieClip;
      
      private var m_VBLoader:Loader;
      
      private var m_DescText:String = "";
      
      public function StatsPage_SpecialTab()
      {
         super();
         TabIndex = NewPipBoyShared.STATS_TAB_SPECIAL;
         this.List_mc.listEntryClass_Inspectable = "SpecialListEntry";
         this.List_mc.numListItems_Inspectable = 7;
         this.List_mc.restoreListIndex_Inspectable = false;
         this.List_mc.enableScrollWrap = true;
         this.m_VBLoader = new Loader();
         this.List_mc.addEventListener(BSScrollingList.SELECTION_CHANGE,this.onListSelectionChange);
      }
      
      override public function processProvider(param1:Object, param2:uint) : void
      {
         this.List_mc.entryList = param1.SpecialStatsA;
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
      
      private function onListSelectionChange(param1:Event) : *
      {
         var _loc2_:URLRequest = null;
         var _loc3_:LoaderContext = null;
         if(this.List_mc.selectedIndex != -1)
         {
            this.VBHolder_mc.removeChildren();
            if(this.List_mc.selectedIndex < NewPipBoyShared.SPECIAL_CLIP_SWFS.length)
            {
               _loc2_ = new URLRequest("Components/VaultBoys/SPECIAL/" + NewPipBoyShared.SPECIAL_CLIP_SWFS[this.List_mc.selectedIndex] + ".swf");
               _loc3_ = new LoaderContext(false,ApplicationDomain.currentDomain);
               this.m_VBLoader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onVBLoadComplete);
               this.m_VBLoader.load(_loc2_,_loc3_);
            }
            this.Description_tf.text = this.List_mc.selectedEntry.Description;
            GlobalFunc.PlayMenuSound(GlobalFunc.MENU_SOUND_FOCUS_CHANGE);
         }
      }
      
      override public function ProcessRightThumbstickInput(param1:uint) : Boolean
      {
         switch(param1)
         {
            case NewPipBoyShared.DIRECTION_UP:
               --this.Description_tf.scrollV;
               break;
            case NewPipBoyShared.DIRECTION_DOWN:
               this.Description_tf.scrollV += 1;
         }
         return true;
      }
      
      private function onVBLoadComplete(param1:Event) : *
      {
         param1.target.removeEventListener(Event.COMPLETE,this.onVBLoadComplete);
         this.VBHolder_mc.addChild(param1.target.content);
      }
   }
}

