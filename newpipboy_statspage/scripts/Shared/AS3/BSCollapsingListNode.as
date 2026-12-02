package Shared.AS3
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class BSCollapsingListNode extends EventDispatcher
   {
      
      public static const SELECT_EVENT:String = "BSCollapsingList::Select";
      
      public static const INTERACT_EVENT:String = "BSCollapsingList::Interact";
      
      public static const COLLAPSE_EVENT:String = "BSCollapsingList::Collapse";
      
      public static const EXPAND_EVENT:String = "BSCollapsingList::Expand";
      
      public static const HIERARCHY_UPDATE_EVENT:String = "BSCollapsingList::HierarchyUpdate";
      
      public static const UPDATE_EVENT:String = "BSCollapsingList::Update";
      
      public static const VISIBLE_FILTER_FLAG:int = 1 << 1;
      
      public var filterFlag:int = 0;
      
      private var m_Parent:BSCollapsingListNode = null;
      
      private var m_NodeName:String;
      
      private var m_Visible:Boolean = true;
      
      private var m_ItemIndex:uint = 0;
      
      private var m_Data:Object;
      
      private var m_Children:Array = new Array();
      
      private var m_Level:uint = 0;
      
      private var m_Expanded:Boolean = false;
      
      private var m_AllowMultipleExpandedCategories:Boolean = true;
      
      private var m_CollapseSubWhenCollapsing:Boolean = true;
      
      private var m_ValidBackTarget:Boolean = true;
      
      public function BSCollapsingListNode(param1:String)
      {
         super();
         this.m_NodeName = param1;
      }
      
      public function get parentNode() : BSCollapsingListNode
      {
         return this.m_Parent;
      }
      
      public function set parentNode(param1:BSCollapsingListNode) : *
      {
         this.m_Parent = param1;
      }
      
      public function get data() : Object
      {
         return this.m_Data;
      }
      
      public function set data(param1:Object) : *
      {
         this.m_Data = param1;
      }
      
      public function get nodeName() : String
      {
         return this.m_NodeName;
      }
      
      public function set nodeName(param1:String) : *
      {
         this.m_NodeName = param1;
      }
      
      public function get itemIndex() : uint
      {
         return this.m_ItemIndex;
      }
      
      public function set itemIndex(param1:uint) : *
      {
         this.m_ItemIndex = param1;
      }
      
      public function get level() : uint
      {
         return this.m_Level;
      }
      
      public function set level(param1:uint) : *
      {
         this.m_Level = param1;
      }
      
      public function get expanded() : Boolean
      {
         return this.m_Expanded;
      }
      
      public function set expanded(param1:Boolean) : *
      {
         this.m_Expanded = param1;
      }
      
      public function get visible() : Boolean
      {
         return this.m_Visible;
      }
      
      public function set visible(param1:Boolean) : *
      {
         this.m_Visible = param1;
         this.updateVisibility();
      }
      
      public function get allowMultipleExpandedCategories() : Boolean
      {
         return this.m_AllowMultipleExpandedCategories;
      }
      
      public function set allowMultipleExpandedCategories(param1:Boolean) : *
      {
         this.m_AllowMultipleExpandedCategories = param1;
      }
      
      public function get collapseSubWhenCollapsing() : Boolean
      {
         return this.m_CollapseSubWhenCollapsing;
      }
      
      public function set collapseSubWhenCollapsing(param1:Boolean) : *
      {
         this.m_CollapseSubWhenCollapsing = param1;
      }
      
      public function get validBackTarget() : Boolean
      {
         return this.m_ValidBackTarget;
      }
      
      public function set validBackTarget(param1:Boolean) : *
      {
         this.m_ValidBackTarget = param1;
      }
      
      public function get children() : Array
      {
         return this.m_Children;
      }
      
      public function isLeaf() : Boolean
      {
         return this.m_Children.length == 0;
      }
      
      public function isCategory() : Boolean
      {
         return this.m_Children.length > 0;
      }
      
      public function hasParent() : Boolean
      {
         return this.m_Parent != null;
      }
      
      public function isRoot() : Boolean
      {
         return this.m_Parent == null;
      }
      
      public function append(param1:BSCollapsingListNode, param2:Boolean = true) : *
      {
         if(param1.parentNode == null)
         {
            this.m_Children.push(param1);
            param1.parentNode = this;
            param1.level = this.level + 1;
            if(this.expanded)
            {
               param1.updateVisibility();
            }
            if(param2)
            {
               this.triggerHierarchyUpdateEvent();
            }
         }
         else
         {
            trace("BSCollapsingListNode::append -- Cannot add a child that alreade have a parent.");
         }
      }
      
      public function clear(param1:Boolean = true) : *
      {
         var _loc2_:* = undefined;
         for each(_loc2_ in this.m_Children)
         {
            if(_loc2_ is BSCollapsingListNode)
            {
               _loc2_.parentNode = null;
            }
            else
            {
               trace("BSCollapsingListNode::clear -- Removing a child that is not of the correct type.");
            }
         }
         this.m_Children = new Array();
         if(param1)
         {
            this.triggerUpdateEvent();
         }
      }
      
      public function triggerHierarchyUpdateEvent() : *
      {
         dispatchEvent(new Event(BSCollapsingListNode.HIERARCHY_UPDATE_EVENT,true,true));
         if(this.m_Parent != null)
         {
            this.m_Parent.triggerHierarchyUpdateEvent();
         }
      }
      
      public function triggerUpdateEvent(param1:Boolean = false) : *
      {
         if(param1 || this.isVisible())
         {
            dispatchEvent(new Event(BSCollapsingListNode.UPDATE_EVENT,true,true));
            if(this.m_Parent != null)
            {
               this.m_Parent.triggerUpdateEvent(param1);
            }
         }
      }
      
      public function isVisible() : Boolean
      {
         return this.m_Visible && (this.m_Parent == null || this.m_Parent.expanded && this.m_Parent.isVisible());
      }
      
      public function updateVisibility() : *
      {
         if(this.isVisible())
         {
            this.filterFlag |= BSCollapsingListNode.VISIBLE_FILTER_FLAG;
         }
         else
         {
            this.filterFlag &= ~BSCollapsingListNode.VISIBLE_FILTER_FLAG;
         }
      }
      
      public function expand(param1:Boolean = true) : Boolean
      {
         var _loc3_:* = undefined;
         var _loc2_:* = false;
         if(!this.m_Expanded)
         {
            if(this.m_Parent != null)
            {
               if(!this.m_Parent.expanded)
               {
                  this.m_Parent.expand(false);
               }
               if(!this.m_Parent.allowMultipleExpandedCategories)
               {
                  this.m_Parent.collapseAll();
               }
            }
            this.m_Expanded = true;
            _loc2_ = true;
            for each(_loc3_ in this.m_Children)
            {
               _loc3_.updateVisibility();
            }
            if(param1)
            {
               this.triggerUpdateEvent();
            }
            dispatchEvent(new Event(BSCollapsingListNode.EXPAND_EVENT,true,true));
         }
         return _loc2_;
      }
      
      public function collapse(param1:Boolean = true) : Boolean
      {
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         var _loc5_:* = undefined;
         var _loc2_:* = false;
         if(this.m_Expanded)
         {
            if(this.m_CollapseSubWhenCollapsing)
            {
               for each(_loc4_ in this.m_Children)
               {
                  _loc5_ = _loc4_ as BSCollapsingListNode;
                  if(_loc5_ != null)
                  {
                     _loc5_.collapse();
                  }
               }
            }
            this.m_Expanded = false;
            _loc2_ = true;
            for each(_loc3_ in this.m_Children)
            {
               _loc3_.updateVisibility();
            }
            if(param1)
            {
               this.triggerUpdateEvent();
            }
            dispatchEvent(new Event(BSCollapsingListNode.COLLAPSE_EVENT,true,true));
         }
         return _loc2_;
      }
      
      protected function collapseAll(param1:Boolean = true) : *
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         for each(_loc2_ in this.children)
         {
            _loc3_ = _loc2_ as BSCollapsingListNode;
            if(_loc3_ != null)
            {
               _loc3_.collapse(false);
            }
         }
         if(param1)
         {
            this.triggerUpdateEvent();
         }
      }
      
      public function toggle(param1:Boolean = true) : *
      {
         if(this.m_Expanded)
         {
            this.collapse(param1);
         }
         else
         {
            this.expand(param1);
         }
      }
      
      public function saveState(param1:int) : Object
      {
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         var _loc2_:Object = new Object();
         _loc2_["Expanded"] = this.m_Expanded;
         for each(_loc3_ in this.m_Children)
         {
            if(_loc3_ is BSCollapsingListNode)
            {
               _loc2_["_" + _loc3_.id] = _loc3_.saveState(param1);
            }
            if(_loc3_.itemIndex == param1)
            {
               _loc4_ = _loc3_.id;
               if(_loc4_ != null)
               {
                  _loc2_["Selected"] = _loc4_;
               }
            }
         }
         return _loc2_;
      }
      
      public function loadState(param1:Object) : *
      {
         var _loc3_:* = undefined;
         if(Boolean(param1.hasOwnProperty("Expanded")) && param1["Expanded"] as Boolean)
         {
            this.expand(false);
         }
         else
         {
            this.collapse(false);
         }
         var _loc2_:String = param1.hasOwnProperty("Selected") ? param1["Selected"] as String : null;
         for each(_loc3_ in this.m_Children)
         {
            if(_loc3_ is BSCollapsingListNode)
            {
               if(param1.hasOwnProperty("_" + _loc3_.id))
               {
                  _loc3_.loadState(param1["_" + _loc3_.id]);
               }
            }
         }
      }
      
      public function loadSelected(param1:Object, param2:BSCollapsingList) : *
      {
         var _loc3_:* = undefined;
         if(param1.hasOwnProperty("Selected"))
         {
            this.applySelected(param1["Selected"] as String,param2);
         }
         else
         {
            for each(_loc3_ in this.m_Children)
            {
               if(_loc3_ is BSCollapsingListNode)
               {
                  if(param1.hasOwnProperty("_" + _loc3_.id))
                  {
                     _loc3_.loadSelected(param1["_" + _loc3_.id],param2);
                  }
               }
            }
         }
      }
      
      private function applySelected(param1:String, param2:BSCollapsingList) : *
      {
         var _loc3_:* = undefined;
         var _loc4_:String = null;
         for each(_loc3_ in this.m_Children)
         {
            _loc4_ = _loc3_.id;
            if(_loc4_ != null && _loc4_ == param1)
            {
               param2.selectedIndex = _loc3_.itemIndex;
               break;
            }
         }
      }
      
      public function get id() : String
      {
         return this.m_NodeName;
      }
   }
}

