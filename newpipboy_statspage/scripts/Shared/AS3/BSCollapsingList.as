package Shared.AS3
{
   import flash.events.Event;
   
   public class BSCollapsingList extends BSScrollingList
   {
      
      private var m_RootNode:BSCollapsingListNode = new BSCollapsingListNode("Root");
      
      private var m_OverrideAllowMultipleExpandedCategories:Object = null;
      
      private var m_OverrideCollapseChildrenWhenCollapsingNode:Object = null;
      
      private var m_OverrideSupportBackAsGoToParent:Object = null;
      
      public function BSCollapsingList()
      {
         super();
         this.m_RootNode.expanded = true;
         this.m_RootNode.validBackTarget = false;
         this.m_RootNode.addEventListener(BSCollapsingListNode.HIERARCHY_UPDATE_EVENT,this.onHierarchyUpdate);
         this.m_RootNode.addEventListener(BSCollapsingListNode.UPDATE_EVENT,this.onUpdate);
         addEventListener(BSScrollingList.SELECTION_CHANGE,this.onSelectionChange);
         addEventListener(BSScrollingList.ITEM_PRESS,this.onItemPressed);
         filterer.itemFilter = BSCollapsingListNode.VISIBLE_FILTER_FLAG;
      }
      
      public function get rootNode() : BSCollapsingListNode
      {
         return this.m_RootNode;
      }
      
      public function set allowMultipleExpandedCategories(param1:Boolean) : *
      {
         this.m_OverrideAllowMultipleExpandedCategories = param1;
      }
      
      public function set collapseChildrenWhenCollapsingNode(param1:Boolean) : *
      {
         this.m_OverrideCollapseChildrenWhenCollapsingNode = param1;
      }
      
      public function set supportBackAsGoToParent(param1:Boolean) : *
      {
         this.m_OverrideSupportBackAsGoToParent = param1;
      }
      
      public function buildEntries() : *
      {
         entryList = new Array();
         this.buildEntriesRecursive(this.m_RootNode);
         this.processOverrides(this.m_RootNode);
         InvalidateData();
      }
      
      private function buildEntriesRecursive(param1:BSCollapsingListNode) : *
      {
         var _loc2_:BSCollapsingListNode = null;
         for each(_loc2_ in param1.children)
         {
            this.processOverrides(_loc2_);
            _loc2_.itemIndex = entryList.length;
            entryList.push(_loc2_);
            if(_loc2_.isCategory())
            {
               this.buildEntriesRecursive(_loc2_);
            }
         }
      }
      
      private function processOverrides(param1:BSCollapsingListNode) : *
      {
         if(this.m_OverrideAllowMultipleExpandedCategories != null)
         {
            param1.allowMultipleExpandedCategories = this.m_OverrideAllowMultipleExpandedCategories;
         }
         if(this.m_OverrideCollapseChildrenWhenCollapsingNode != null)
         {
            param1.collapseSubWhenCollapsing = this.m_OverrideCollapseChildrenWhenCollapsingNode;
         }
         if(this.m_OverrideSupportBackAsGoToParent != null)
         {
            param1.validBackTarget = this.m_OverrideSupportBackAsGoToParent;
         }
      }
      
      public function goToNode(param1:Function) : *
      {
         var _loc2_:* = this.goToNodeRecursive(this.m_RootNode,param1);
         if(_loc2_ >= 0)
         {
            selectedIndex = _loc2_;
         }
      }
      
      private function goToNodeRecursive(param1:BSCollapsingListNode, param2:Function) : int
      {
         var _loc4_:BSCollapsingListNode = null;
         var _loc3_:int = -1;
         if(param2(param1))
         {
            _loc3_ = int(param1.itemIndex);
         }
         else
         {
            for each(_loc4_ in param1.children)
            {
               if(_loc4_.isCategory())
               {
                  _loc3_ = this.goToNodeRecursive(_loc4_,param2);
                  if(_loc3_ >= 0)
                  {
                     _loc4_.expand();
                     break;
                  }
               }
               else if(param2(_loc4_))
               {
                  _loc3_ = int(_loc4_.itemIndex);
                  break;
               }
            }
         }
         return _loc3_;
      }
      
      public function findNode(param1:Function) : BSCollapsingListNode
      {
         return this.findNodeRecursive(this.m_RootNode,param1);
      }
      
      private function findNodeRecursive(param1:BSCollapsingListNode, param2:Function) : BSCollapsingListNode
      {
         var _loc4_:BSCollapsingListNode = null;
         var _loc3_:BSCollapsingListNode = null;
         if(param2(param1))
         {
            _loc3_ = param1;
         }
         else
         {
            for each(_loc4_ in param1.children)
            {
               if(_loc4_.isCategory())
               {
                  _loc3_ = this.findNodeRecursive(_loc4_,param2);
                  if(_loc3_ != null)
                  {
                     break;
                  }
               }
               else if(param2(_loc4_))
               {
                  _loc3_ = _loc4_;
                  break;
               }
            }
         }
         return _loc3_;
      }
      
      public function saveState(param1:Boolean = false) : Object
      {
         var _loc2_:* = this.m_RootNode.saveState(selectedIndex);
         _loc2_["ScrollPosition"] = scrollPosition;
         if(param1)
         {
            this.m_RootNode.clear(false);
         }
         return _loc2_;
      }
      
      public function loadState(param1:Object, param2:Boolean = true) : *
      {
         if(param2)
         {
            this.buildEntries();
         }
         this.m_RootNode.loadState(param1);
         if(param2)
         {
            InvalidateData();
            scrollPosition = param1["ScrollPosition"] as uint;
            this.m_RootNode.loadSelected(param1,this);
         }
      }
      
      private function onHierarchyUpdate(param1:Event) : *
      {
         this.buildEntries();
      }
      
      private function onUpdate(param1:Event) : *
      {
         InvalidateData();
      }
      
      private function onItemPressed(param1:Event) : *
      {
         var _loc2_:* = selectedEntry;
         if(_loc2_ != null)
         {
            if(_loc2_.isCategory())
            {
               _loc2_.toggle();
               param1 = new Event(_loc2_.Expanded ? BSCollapsingListNode.EXPAND_EVENT : BSCollapsingListNode.COLLAPSE_EVENT,true,true);
               _loc2_.dispatchEvent(param1);
               dispatchEvent(param1);
            }
            else
            {
               param1 = new Event(BSCollapsingListNode.INTERACT_EVENT,true,true);
               _loc2_.dispatchEvent(param1);
               dispatchEvent(param1);
            }
         }
      }
      
      private function onSelectionChange(param1:Event) : *
      {
         var _loc2_:* = selectedEntry;
         if(_loc2_ != null)
         {
            _loc2_.dispatchEvent(new Event(BSCollapsingListNode.SELECT_EVENT,true,true));
         }
      }
      
      public function goToPreviousCategory() : *
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = false;
         var _loc2_:* = selectedEntry as BSCollapsingListNode;
         if(_loc2_ != null && _loc2_.parentNode != null)
         {
            if(_loc2_.isCategory())
            {
               _loc3_ = _loc2_.itemIndex - 1;
               while(_loc3_ >= _loc2_.parentNode.itemIndex && _loc3_ >= 0)
               {
                  _loc4_ = entryList[_loc3_] as BSCollapsingListNode;
                  if(_loc4_ != null && _loc4_.isCategory() && _loc4_.level >= _loc2_.level)
                  {
                     selectedIndex = _loc3_;
                     _loc1_ = true;
                     break;
                  }
                  _loc3_--;
               }
            }
            else
            {
               this.goToParent();
            }
         }
         return _loc1_;
      }
      
      public function goToNextCategory() : Boolean
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc1_:* = false;
         var _loc2_:* = selectedEntry as BSCollapsingListNode;
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.itemIndex + 1;
            while(_loc3_ < entryList.length)
            {
               _loc4_ = entryList[_loc3_] as BSCollapsingListNode;
               if(_loc4_ != null && _loc4_.isCategory() && _loc4_.level >= _loc2_.level)
               {
                  selectedIndex = _loc3_;
                  _loc1_ = true;
                  break;
               }
               _loc3_++;
            }
         }
         return _loc1_;
      }
      
      public function goToParent() : Boolean
      {
         var _loc1_:* = false;
         var _loc2_:* = selectedEntry;
         if(_loc2_.parentNode != null && _loc2_.parentNode.validBackTarget && !_loc2_.parentNode.isRoot())
         {
            selectedIndex = _loc2_.parentNode.itemIndex;
            _loc1_ = true;
         }
         return _loc1_;
      }
      
      public function processUserEvent(param1:String, param2:Boolean) : Boolean
      {
         var _loc3_:Boolean = false;
         if(!param2 && stage.focus == this && selectedIndex > -1)
         {
            switch(param1)
            {
               case "Left":
               case "Cancel":
                  _loc3_ = this.goToParent();
                  break;
               case "LShoulder":
               case "PrevCategory":
                  _loc3_ = this.goToPreviousCategory();
                  break;
               case "RShoulder":
               case "NextCategory":
                  _loc3_ = this.goToNextCategory();
            }
         }
         return _loc3_;
      }
   }
}

