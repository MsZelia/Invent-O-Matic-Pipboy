package
{
   import Shared.AS3.BSCollapsingList;
   import Shared.AS3.BSCollapsingListNode;
   import Shared.AS3.BSScrollingList;
   import Shared.AS3.Data.BSUIDataManager;
   import Shared.AS3.Events.CustomEvent;
   import Shared.EnumHelper;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol313")]
   public class StatsPage_WorldPetsTab extends IPipBoyTab
   {
      
      public static var SelectedFormID:uint = 0;
      
      public static var ActiveCampPets:Array = new Array();
      
      public static const PROVIDER_DATA:* = EnumHelper.GetEnum(0);
      
      public static const PROVIDER_ENTRY_DATA:* = EnumHelper.GetEnum();
      
      public static const PROVIDER_SELECTION_DATA:* = EnumHelper.GetEnum();
      
      public static const PROVIDER_BUFF_DATA:* = EnumHelper.GetEnum();
      
      public var PetList_mc:BSCollapsingList;
      
      public var VBHolder_mc:MovieClip;
      
      public var PetInfo_mc:WorldPetsInfoPanel;
      
      public var DisabledMessage_tf:TextField;
      
      public var InformationMessage_tf:TextField;
      
      public var BuffList_mc:BSScrollingList;
      
      public var BuffPanel_mc:MovieClip;
      
      private var m_CurrentData:Object;
      
      private var m_IsInitialized:Boolean = false;
      
      private var m_BuffMode:Boolean = false;
      
      private var m_ActiveBuffCount:int = 0;
      
      private var m_BuffLimit:int = 2;
      
      public function StatsPage_WorldPetsTab()
      {
         super();
         TabIndex = NewPipBoyShared.STATS_TAB_WORLD_PETS;
         this.PetList_mc.listEntryClass_Inspectable = "WorldPetsListEntry";
         this.PetList_mc.numListItems_Inspectable = 9;
         this.PetList_mc.restoreListIndex_Inspectable = false;
         this.PetList_mc.selectedIndex = 0;
         this.PetList_mc.addEventListener(BSScrollingList.SELECTION_CHANGE,this.onListSelectionChange);
         this.PetList_mc.addEventListener(BSCollapsingListNode.INTERACT_EVENT,this.onItemPressed);
         this.PetList_mc.addEventListener(BSCollapsingListNode.EXPAND_EVENT,this.onExpanded);
         this.PetList_mc.addEventListener(BSCollapsingListNode.COLLAPSE_EVENT,this.onCollapse);
         this.PetList_mc.allowMultipleExpandedCategories = false;
         this.PetInfo_mc.visible = false;
         this.BuffList_mc.restoreListIndex_Inspectable = false;
         this.BuffList_mc.enableScrollWrap = true;
         this.BuffList_mc.listEntryClass_Inspectable = "WorldPetBuffListEntry";
         this.BuffList_mc.numListItems_Inspectable = 9;
         this.BuffList_mc.textOption_Inspectable = BSScrollingList.TEXT_OPTION_SHRINK_TO_FIT;
         this.BuffList_mc.addEventListener(BSScrollingList.SELECTION_CHANGE,this.onListSelectionChange);
         this.BuffList_mc.addEventListener(BSScrollingList.ITEM_PRESS,this.onItemPressed);
         this.BuffList_mc.visible = false;
         this.BuffPanel_mc.visible = false;
         this.DisabledMessage_tf.visible = false;
      }
      
      override public function processProvider(param1:Object, param2:uint) : void
      {
         switch(param2)
         {
            case PROVIDER_DATA:
               this.processBaseData(param1);
               break;
            case PROVIDER_ENTRY_DATA:
               if(param1.Level > 0)
               {
                  this.processEntryUpdate(param1);
               }
            case PROVIDER_SELECTION_DATA:
               this.processSelectionUpdate(param1);
               break;
            case PROVIDER_BUFF_DATA:
               this.processBuffUpdate(param1);
         }
      }
      
      private function processBaseData(param1:Object) : void
      {
         var showDisabledText:Boolean;
         var aData:Object = param1;
         SelectedFormID = aData.SelectedFormID;
         this.m_CurrentData = aData;
         showDisabledText = Boolean(aData.DisabledReason);
         this.PetList_mc.visible = !showDisabledText;
         this.DisabledMessage_tf.visible = showDisabledText;
         this.InformationMessage_tf.visible = !showDisabledText;
         this.m_BuffMode = false;
         this.BuffList_mc.visible = false;
         this.BuffPanel_mc.visible = false;
         if(showDisabledText)
         {
            this.DisabledMessage_tf.text = aData.DisabledReason;
            this.PetInfo_mc.visible = false;
         }
         else
         {
            this.updateEntries();
            this.InformationMessage_tf.text = aData.InformationMessage;
            if(!this.m_IsInitialized)
            {
               this.PetList_mc.goToNode(function(param1:BSCollapsingListNode):Boolean
               {
                  return param1.isLeaf() && param1.data != null && SelectedFormID == param1.data.FormID;
               });
               this.m_IsInitialized = true;
            }
         }
      }
      
      private function processEntryUpdate(param1:Object) : void
      {
         var selectedEntry:BSCollapsingListNode;
         var parentNode:* = undefined;
         var data:* = undefined;
         var parentData:* = undefined;
         var aData:Object = param1;
         var node:* = this.PetList_mc.findNode(function(param1:BSCollapsingListNode):Boolean
         {
            return param1.isLeaf() && aData.FormID == param1.data.FormID;
         });
         if(node != null)
         {
            node.data.HealthPercentage = aData.HealthPercentage;
            parentNode = node.parentNode;
            if(parentNode != null)
            {
               parentNode.data.Level = aData.Level;
               parentNode.data.ExperiencePercentage = aData.ExperiencePercentage;
               parentNode.data.DamageValue = aData.DamageValue;
            }
         }
         selectedEntry = this.PetList_mc.selectedEntry as BSCollapsingListNode;
         if(selectedEntry != null && selectedEntry.isLeaf() && selectedEntry.hasParent())
         {
            data = selectedEntry.data;
            parentData = selectedEntry.parentNode.data;
            this.PetInfo_mc.updateHealth(data.HealthPercentage,data.CurrentHealth,data.TotalHealth);
            this.PetInfo_mc.updateDamage(data.DamageValue);
            this.PetInfo_mc.updateLevel(parentData.Level,parentData.ExperiencePercentage,parentData.MaxLevel);
         }
      }
      
      private function processSelectionUpdate(param1:Object) : void
      {
         if(param1.SelectedFormID != undefined)
         {
            SelectedFormID = param1.SelectedFormID;
            ActiveCampPets.length = 0;
            if(param1.ActiveCampPets != null)
            {
               ActiveCampPets = param1.ActiveCampPets.concat();
            }
            this.PetList_mc.InvalidateData();
         }
      }
      
      private function processBuffUpdate(param1:Object) : void
      {
         var _loc3_:Object = null;
         if(!this.m_BuffMode)
         {
            return;
         }
         var _loc2_:Array = param1.Buffs;
         this.m_BuffLimit = param1.BuffLimit;
         if(_loc2_.length == 0)
         {
            this.BuffList_mc.visible = false;
            this.BuffPanel_mc.visible = false;
            this.DisabledMessage_tf.visible = true;
            this.DisabledMessage_tf.text = "$NoPetBuffsAvailable";
         }
         else
         {
            this.BuffList_mc.visible = true;
            this.BuffPanel_mc.visible = true;
            this.DisabledMessage_tf.visible = false;
         }
         this.BuffList_mc.entryList = _loc2_;
         this.m_ActiveBuffCount = 0;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_.IsEquipped)
            {
               ++this.m_ActiveBuffCount;
            }
         }
         this.checkBuffLimit();
         if(this.BuffList_mc.selectedIndex == -1)
         {
            this.BuffList_mc.selectedIndex = 0;
         }
      }
      
      private function updateEntries() : void
      {
         var _loc2_:* = undefined;
         var _loc3_:BSCollapsingListNode = null;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc1_:* = this.PetList_mc.saveState(true);
         for each(_loc2_ in this.m_CurrentData.Species)
         {
            _loc3_ = new BSCollapsingListNode(_loc2_.Name.toUpperCase());
            _loc3_.data = _loc2_;
            this.PetList_mc.rootNode.append(_loc3_,false);
            for each(_loc4_ in _loc2_.Skins)
            {
               _loc5_ = new BSCollapsingListNode(_loc4_.Name);
               _loc5_.data = _loc4_;
               _loc3_.append(_loc5_,false);
            }
         }
         this.PetList_mc.loadState(_loc1_,true);
      }
      
      override public function SetPlatform(param1:uint, param2:Boolean, param3:uint, param4:uint) : void
      {
         this.PetList_mc.SetPlatform(param1,param2,param3,param4);
         this.BuffList_mc.SetPlatform(param1,param2,param3,param4);
      }
      
      override public function OnEntry() : void
      {
         stage.focus = this.PetList_mc;
      }
      
      override public function OnExit() : void
      {
         this.BuffList_mc.visible = false;
         this.BuffPanel_mc.visible = false;
         this.m_BuffMode = false;
      }
      
      private function onListSelectionChange(param1:Event) : *
      {
         var _loc2_:* = undefined;
         if(this.m_BuffMode)
         {
            this.BuffPanel_mc.BuffDescription_tf.text = this.BuffList_mc.selectedEntry.Description;
            this.BuffPanel_mc.BuffDescriptionBackground_mc.height = this.BuffPanel_mc.BuffDescription_tf.textHeight;
            this.BuffPanel_mc.Rank_tf.text = this.BuffList_mc.selectedEntry.Rank;
            this.BuffPanel_mc.BuffIcon_mc.gotoAndStop(this.BuffList_mc.selectedEntry.IconLink);
         }
         else
         {
            _loc2_ = this.PetList_mc.selectedEntry as BSCollapsingListNode;
            if(Boolean(_loc2_.isLeaf()) && Boolean(_loc2_.hasParent()) && _loc2_.data.FormID > 0)
            {
               this.displaySkinInfo(_loc2_.data,_loc2_.parentNode.data);
               BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_WORLD_PET_UPDATE3D,{"ID":_loc2_.data.FormID}));
            }
            else
            {
               this.hideSkinInfo();
               BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_WORLD_PET_UPDATE3D,{"ID":0}));
            }
         }
         GlobalFunc.PlayMenuSound("UIPetPipboyFocus");
      }
      
      private function displaySkinInfo(param1:Object, param2:Object) : *
      {
         this.PetInfo_mc.updateHealth(param1.HealthPercentage,param1.CurrentHealth,param1.TotalHealth);
         this.PetInfo_mc.updateLevel(param2.Level,param2.ExperiencePercentage,param2.MaxLevel);
         this.PetInfo_mc.updateName(param1.DisplayName);
         this.PetInfo_mc.updateDamage(param1.DamageValue);
         this.PetInfo_mc.visible = true;
      }
      
      private function hideSkinInfo() : *
      {
         this.PetInfo_mc.visible = false;
      }
      
      private function onItemPressed(param1:Event) : *
      {
         var _loc2_:* = undefined;
         if(this.m_BuffMode)
         {
            _loc2_ = this.BuffList_mc.selectedEntry;
            if(_loc2_ != null)
            {
               if(_loc2_.IsEquipped)
               {
                  BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_SELECT_BUFF,{"ItemHandle":_loc2_.ItemHandle}));
                  --this.m_ActiveBuffCount;
               }
               else if(this.m_ActiveBuffCount < this.m_BuffLimit)
               {
                  BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_SELECT_BUFF,{"ItemHandle":_loc2_.ItemHandle}));
                  ++this.m_ActiveBuffCount;
               }
            }
         }
         else
         {
            _loc2_ = this.PetList_mc.selectedEntry;
            if(_loc2_ != null)
            {
               if(_loc2_.data.FormID == SelectedFormID)
               {
                  BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_WORLD_PET_UNSELECT,{}));
                  GlobalFunc.PlayMenuSound("UIPetPipboySelectDespawnGeneric");
               }
               else if(_loc2_.data.FormID > 0)
               {
                  BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_WORLD_PET_SELECT,{"ID":_loc2_.data.FormID}));
                  GlobalFunc.PlayMenuSound("UIPetPipboySelectSpawnGeneric");
               }
               this.PetList_mc.UpdateList();
            }
         }
      }
      
      private function onExpanded(param1:Event) : *
      {
         GlobalFunc.PlayMenuSound("UIPetPipboyListExpand");
      }
      
      private function onCollapse(param1:Event) : *
      {
         GlobalFunc.PlayMenuSound("UIPetPipboyListCollapse");
      }
      
      override public function ProcessUserEvent(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         switch(param1)
         {
            case "Drop":
               BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_OPEN_ATOMIC_SHOP,{}));
               _loc2_ = true;
               break;
            case "ShowOnMap":
               this.toggleBuffMode();
               _loc2_ = true;
               break;
            case "Inspect":
               BSUIDataManager.dispatchEvent(new Event(NewPipBoyShared.STAT_VIEW_PETPROGRESSION));
               _loc2_ = true;
         }
         if(!_loc2_ && stage.focus == this.PetList_mc)
         {
            _loc2_ = this.PetList_mc.processUserEvent(param1,false);
         }
         return _loc2_;
      }
      
      private function toggleBuffMode() : void
      {
         var _loc1_:* = undefined;
         this.m_BuffMode = !this.m_BuffMode;
         BSUIDataManager.dispatchEvent(new CustomEvent(NewPipBoyShared.STAT_TOGGLE_MODE,{"mode":this.m_BuffMode}));
         if(this.m_BuffMode)
         {
            this.PetList_mc.visible = false;
            this.VBHolder_mc.visible = false;
            this.PetInfo_mc.visible = false;
            this.DisabledMessage_tf.visible = false;
            this.InformationMessage_tf.visible = false;
            stage.focus = this.BuffList_mc;
            this.BuffList_mc.InvalidateData();
         }
         else
         {
            this.BuffList_mc.visible = false;
            this.BuffPanel_mc.visible = false;
            this.DisabledMessage_tf.visible = false;
            _loc1_ = this.PetList_mc.selectedEntry as BSCollapsingListNode;
            if(Boolean(_loc1_.isLeaf()) && Boolean(_loc1_.hasParent()) && _loc1_.data.FormID > 0)
            {
               this.displaySkinInfo(_loc1_.data,_loc1_.parentNode.data);
            }
            else
            {
               this.hideSkinInfo();
            }
            this.PetList_mc.visible = true;
            stage.focus = this.PetList_mc;
         }
         GlobalFunc.PlayMenuSound("UIPetPipboyFocus");
      }
      
      private function checkBuffLimit() : void
      {
         var _loc1_:Object = null;
         for each(_loc1_ in this.BuffList_mc.entryList)
         {
            _loc1_.IsDisabled = this.m_ActiveBuffCount >= this.m_BuffLimit && !_loc1_.IsEquipped;
         }
         this.BuffList_mc.InvalidateData();
         this.BuffList_mc.UpdateList();
      }
   }
}

