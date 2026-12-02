package
{
   import Shared.AS3.Data.BSUIDataManager;
   import flash.events.Event;
   
   public class NewPipboy_StatsPage extends IPipBoyPage
   {
      
      public var StatusTab_mc:StatsPage_StatusTab;
      
      public var SPECIALTab_mc:StatsPage_SpecialTab;
      
      public var EffectsTab_mc:StatsPage_EffectsTab;
      
      public var PerksTab_mc:StatsPage_PerksTab;
      
      public var CollectionsTab_mc:StatsPage_CollectionsTab;
      
      public var WorldPetsTab_mc:StatsPage_WorldPetsTab;
      
      public var TitlesPrefixTab_mc:StatsPage_TitlesTab;
      
      public var TitlesSuffixTab_mc:StatsPage_TitlesTab;
      
      public function NewPipboy_StatsPage()
      {
         super();
         m_EventPrefix = "STATS::";
      }
      
      override public function onAddedToStage(param1:Event) : void
      {
         AddTab(this.WorldPetsTab_mc);
         AddTab(this.StatusTab_mc);
         AddTab(this.EffectsTab_mc);
         AddTab(this.PerksTab_mc);
         AddTab(this.SPECIALTab_mc);
         AddTab(this.CollectionsTab_mc);
         AddTab(this.TitlesPrefixTab_mc);
         AddTab(this.TitlesSuffixTab_mc);
      }
      
      override public function processProvider(param1:Object, param2:uint = 0) : void
      {
         PageData = param1;
         if(CurrentTab != null)
         {
            CurrentTab.processProvider(param1,param2);
         }
      }
      
      override public function refreshCurrentTab() : void
      {
         switch(CurrentTabIndex)
         {
            case NewPipBoyShared.STATS_TAB_STATUS:
               CurrentTab = this.StatusTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_EFFECTS:
               CurrentTab = this.EffectsTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_PERKS:
               CurrentTab = this.PerksTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_SPECIAL:
               CurrentTab = this.SPECIALTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_COLLECTIONS:
               CurrentTab = this.CollectionsTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_WORLD_PETS:
               CurrentTab = this.WorldPetsTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_PREFIX:
               CurrentTab = this.TitlesPrefixTab_mc;
               break;
            case NewPipBoyShared.STATS_TAB_SUFFIX:
               CurrentTab = this.TitlesSuffixTab_mc;
               break;
            default:
               CurrentTab = null;
         }
         SetTabVisibility();
      }
      
      override public function ProcessUserEvent(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         switch(param1)
         {
            case "Stimpak":
               BSUIDataManager.dispatchEvent(new Event(NewPipBoyShared.STAT_USE_STIMPAK));
               _loc2_ = true;
               break;
            case "Radaway":
               BSUIDataManager.dispatchEvent(new Event(NewPipBoyShared.STAT_USE_RADAWAY));
               _loc2_ = true;
         }
         if(!_loc2_ && Boolean(CurrentTab))
         {
            return CurrentTab.ProcessUserEvent(param1);
         }
         return _loc2_;
      }
      
      override public function SetPlatform(param1:uint, param2:Boolean, param3:uint, param4:uint) : void
      {
         this.StatusTab_mc.SetPlatform(param1,param2,param3,param4);
         this.EffectsTab_mc.SetPlatform(param1,param2,param3,param4);
         this.PerksTab_mc.SetPlatform(param1,param2,param3,param4);
         this.SPECIALTab_mc.SetPlatform(param1,param2,param3,param4);
         this.CollectionsTab_mc.SetPlatform(param1,param2,param3,param4);
         if(this.WorldPetsTab_mc != null)
         {
            this.WorldPetsTab_mc.SetPlatform(param1,param2,param3,param4);
         }
         this.TitlesPrefixTab_mc.SetPlatform(param1,param2,param3,param4);
         this.TitlesSuffixTab_mc.SetPlatform(param1,param2,param3,param4);
      }
      
      override public function set SharedData(param1:Object) : void
      {
         super.SharedData = param1;
         if(CurrentTab == this.StatusTab_mc)
         {
            this.StatusTab_mc.setSharedInfo(param1);
         }
      }
   }
}

