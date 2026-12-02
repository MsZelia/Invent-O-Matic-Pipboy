package
{
   import Shared.AS3.BSUIComponent;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol440")]
   public class ItemCard extends BSUIComponent
   {
      
      public static const EVENT_ITEM_CARD_UPDATED:String = "ItemCard::Updated";
      
      private var _InfoObj:Array;
      
      private var _showItemDesc:Boolean;
      
      private var _showValueEntry:Boolean;
      
      private var bItemHealthEnabled:Boolean;
      
      private var m_Count:uint = 0;
      
      private const ET_STANDARD:uint = 0;
      
      private const ET_AMMO:uint = 1;
      
      private const ET_DMG_WEAP:uint = 2;
      
      private const ET_DMG_ARMO:uint = 3;
      
      private const ET_TIMED_EFFECT:uint = 4;
      
      private const ET_COMPONENTS_LIST:uint = 5;
      
      private const ET_ITEM_DESCRIPTION:uint = 6;
      
      private const ET_LEGENDARY_AND_LEVEL:uint = 7;
      
      private const ET_ITEM_HEALTH:uint = 8;
      
      private const ET_VALUE:uint = 9;
      
      private const ET_FIRE_MODE:uint = 10;
      
      private const ET_HIDE_DIFFERENCE:uint = 11;
      
      private const ET_UNSPECIFIED:uint = 12;
      
      private var m_BlankEntryFillTarget:uint = 0;
      
      private var m_EntrySpacing:Number = -3.5;
      
      private var m_EntrySpacingChanged:Boolean = false;
      
      private var m_EntryCount:int = 0;
      
      private var m_BottomUp:Boolean = true;
      
      private var _currencyType:uint = 0;
      
      public function ItemCard()
      {
         super();
         this._InfoObj = new Array();
         this._showItemDesc = true;
         this._showValueEntry = true;
         this.bItemHealthEnabled = true;
      }
      
      public function set blankEntryFillTarget(param1:uint) : void
      {
         this.m_BlankEntryFillTarget = param1;
      }
      
      public function get blankEntryFillTarget() : uint
      {
         return this.m_BlankEntryFillTarget;
      }
      
      public function set entrySpacing(param1:Number) : *
      {
         this.m_EntrySpacing = param1;
         this.m_EntrySpacingChanged = true;
      }
      
      public function get entryCount() : int
      {
         return this.m_EntryCount;
      }
      
      public function get entrySpacing() : Number
      {
         return this.m_EntrySpacing;
      }
      
      public function set bottomUp(param1:Boolean) : *
      {
         this.m_BottomUp = param1;
      }
      
      public function get bottomUp() : Boolean
      {
         return this.m_BottomUp;
      }
      
      public function set currencyType(param1:uint) : *
      {
         this._currencyType = param1;
      }
      
      public function get InfoObj() : Array
      {
         return this._InfoObj;
      }
      
      public function set InfoObj(param1:Array) : *
      {
         this._InfoObj = param1;
      }
      
      public function set showItemDesc(param1:Boolean) : *
      {
         this._showItemDesc = param1;
      }
      
      public function get showItemDesc() : Boolean
      {
         return this._showItemDesc;
      }
      
      public function set showValueEntry(param1:Boolean) : *
      {
         this._showValueEntry = param1;
      }
      
      public function get showValueEntry() : Boolean
      {
         return this._showValueEntry;
      }
      
      public function get Count() : uint
      {
         return this.m_Count;
      }
      
      public function set Count(param1:uint) : void
      {
         this.m_Count = param1;
      }
      
      public function onDataChange() : *
      {
         SetIsDirty();
      }
      
      override public function redrawUIComponent() : void
      {
         var _loc2_:ItemCard_Entry = null;
         var _loc7_:Object = null;
         var _loc9_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:int = 0;
         var _loc15_:String = null;
         var _loc16_:uint = 0;
         var _loc17_:uint = 0;
         var _loc18_:uint = 0;
         var _loc19_:uint = 0;
         var _loc20_:ItemCard_Entry = null;
         var _loc21_:Object = null;
         var _loc22_:ItemCard_DescriptionEntry = null;
         super.redrawUIComponent();
         while(this.numChildren > 0)
         {
            this.removeChildAt(0);
         }
         var _loc1_:Number = 0;
         var _loc3_:Vector.<ItemCard_Entry> = new Vector.<ItemCard_Entry>();
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Array = new Array();
         var _loc8_:Object = new Object();
         var _loc10_:Number = 0;
         _loc12_ = int(this._InfoObj.length - 1);
         while(_loc12_ >= 0)
         {
            switch(this._InfoObj[_loc12_].text)
            {
               case ItemCard_MultiEntry.DMG_WEAP_ID:
                  _loc4_ ||= ItemCard_MultiEntry.IsEntryValid(this._InfoObj[_loc12_]);
                  break;
               case ItemCard_MultiEntry.DMG_ARMO_ID:
                  _loc5_ ||= ItemCard_MultiEntry.IsEntryValid(this._InfoObj[_loc12_]);
                  break;
               case "$health":
                  _loc8_.currentHealth = this._InfoObj[_loc12_].currentHealth;
                  _loc8_.maxMeterHealth = this._InfoObj[_loc12_].maximumHealth;
                  _loc8_.maximumHealth = this._InfoObj[_loc12_].maximumHealth;
                  break;
               case "currentHealth":
                  _loc8_.currentHealth = this._InfoObj[_loc12_].value;
                  break;
               case "maxMeterHealth":
                  _loc8_.maxMeterHealth = this._InfoObj[_loc12_].value;
                  break;
               case "minMeterHealth":
                  _loc8_.minMeterHealth = this._InfoObj[_loc12_].value;
                  break;
               case "healthPercent":
               case "canSpoil":
               case "isSpoiled":
                  break;
               case "maximumHealth":
                  _loc8_.maxMeterHealth = this._InfoObj[_loc12_].value;
                  _loc8_.maximumHealth = this._InfoObj[_loc12_].value;
                  break;
               case "legendaryMods":
                  _loc10_ = Number(this._InfoObj[_loc12_].value);
                  if(ItemCard_DurabilityEntry.IsEntryValid(this._InfoObj[_loc12_]))
                  {
                     _loc7_ = this._InfoObj[_loc12_];
                  }
                  break;
               case "$StatDurability":
               case "durability":
                  _loc8_.durability = this._InfoObj[_loc12_].value;
                  break;
               case "$StatLevel":
               case "itemLevel":
                  _loc11_ = Number(this._InfoObj[_loc12_].value);
                  break;
               default:
                  _loc15_ = this._InfoObj[_loc12_].text;
                  if(_loc15_.search("dmg_") != -1)
                  {
                     _loc4_ = true;
                     _loc16_ = uint(_loc15_.indexOf("_"));
                     _loc17_ = uint(_loc15_.substr(_loc16_ + 1));
                     this._InfoObj[_loc12_].damageType = _loc17_;
                     this._InfoObj[_loc12_].text = ItemCard_MultiEntry.DMG_WEAP_ID;
                  }
                  else if(_loc15_.search("dr_") != -1)
                  {
                     _loc5_ = true;
                     _loc16_ = uint(_loc15_.indexOf("_"));
                     _loc18_ = uint(_loc15_.substr(_loc16_ + 1));
                     this._InfoObj[_loc12_].damageType = _loc18_;
                     this._InfoObj[_loc12_].text = ItemCard_MultiEntry.DMG_ARMO_ID;
                  }
                  else if(this._InfoObj[_loc12_].entryType != this.ET_ITEM_DESCRIPTION || this._InfoObj[_loc12_].showAsDescription != undefined && !this._InfoObj[_loc12_].showAsDescription)
                  {
                     if(ItemCard_DurabilityEntry.IsEntryValid(this._InfoObj[_loc12_]))
                     {
                        _loc7_ = this._InfoObj[_loc12_];
                     }
                     else
                     {
                        _loc19_ = this.GetEntryType(this._InfoObj[_loc12_]);
                        _loc2_ = this.CreateEntry(_loc19_);
                        if(_loc2_ != null)
                        {
                           if(this._InfoObj[_loc12_].text == "$wt" && this.m_Count > 1)
                           {
                              _loc20_ = new ItemCard_StandardEntry();
                              _loc20_.populateStackWeight(this._InfoObj[_loc12_],this.m_Count);
                              _loc3_.push(_loc20_);
                           }
                           _loc2_.PopulateEntry(this._InfoObj[_loc12_]);
                           _loc3_.push(_loc2_);
                        }
                     }
                  }
                  break;
            }
            _loc12_--;
         }
         if(this._showItemDesc)
         {
            for each(_loc21_ in this._InfoObj)
            {
               if((_loc21_.showAsDescription == true || _loc21_.entryType == this.ET_ITEM_DESCRIPTION) && _loc21_.value != "")
               {
                  _loc6_.push(_loc21_);
               }
            }
         }
         if(_loc11_)
         {
            _loc7_ = {
               "itemLevel":_loc11_,
               "legendaryMods":_loc10_
            };
         }
         if(_loc4_)
         {
            _loc2_ = this.CreateEntry(this.ET_DMG_WEAP);
            if(_loc2_ != null)
            {
               (_loc2_ as ItemCard_MultiEntry).PopulateMultiEntry(this._InfoObj,ItemCard_MultiEntry.DMG_WEAP_ID);
               _loc3_.push(_loc2_);
            }
         }
         if(_loc5_)
         {
            _loc2_ = this.CreateEntry(this.ET_DMG_ARMO);
            if(_loc2_ != null)
            {
               (_loc2_ as ItemCard_MultiEntry).PopulateMultiEntry(this._InfoObj,ItemCard_MultiEntry.DMG_ARMO_ID);
               _loc3_.push(_loc2_);
            }
         }
         if(_loc8_.maxMeterHealth > 0 && _loc8_.currentHealth != -1 && this.bItemHealthEnabled)
         {
            _loc2_ = this.CreateEntry(this.ET_ITEM_HEALTH);
            if(_loc2_ != null)
            {
               (_loc2_ as ItemCard_ItemHealthEntry).PopulateEntry(_loc8_);
               _loc3_.push(_loc2_);
            }
         }
         if(_loc7_ != null)
         {
            _loc2_ = this.CreateEntry(this.ET_LEGENDARY_AND_LEVEL);
            if(_loc2_ != null)
            {
               (_loc2_ as ItemCard_DurabilityEntry).PopulateEntry(_loc7_);
               _loc3_.push(_loc2_);
            }
         }
         if(_loc6_.length > 0)
         {
            _loc2_ = this.CreateEntry(this.ET_ITEM_DESCRIPTION);
            _loc22_ = _loc2_ as ItemCard_DescriptionEntry;
            if(_loc22_ != null)
            {
               _loc22_.PopulateEntries(_loc6_);
               _loc3_.push(_loc2_);
            }
         }
         this.FillBlankEntries(_loc3_);
         var _loc13_:int = int(_loc3_.length);
         if(!this.m_BottomUp)
         {
            _loc3_.reverse();
         }
         this.m_EntryCount = 0;
         var _loc14_:int = 0;
         while(_loc14_ < _loc13_)
         {
            addChild(_loc3_[_loc14_]);
            if(_loc3_[_loc14_] is ItemCard_MultiEntry)
            {
               this.m_EntryCount += (_loc3_[_loc14_] as ItemCard_MultiEntry).entryCount;
            }
            else if(_loc3_[_loc14_] is ItemCard_ComponentsEntry)
            {
               this.m_EntryCount += (_loc3_[_loc14_] as ItemCard_ComponentsEntry).entryCount;
            }
            else
            {
               ++this.m_EntryCount;
            }
            if(this.m_BottomUp)
            {
               if(_loc1_ < 0)
               {
                  _loc1_ -= this.m_EntrySpacing;
               }
               _loc1_ -= _loc3_[_loc14_].height;
               _loc3_[_loc14_].y = _loc1_;
            }
            else
            {
               _loc3_[_loc14_].y = _loc1_;
               _loc1_ += _loc3_[_loc14_].height + this.m_EntrySpacing;
            }
            _loc14_++;
         }
         dispatchEvent(new Event(EVENT_ITEM_CARD_UPDATED,true));
      }
      
      private function FillBlankEntries(param1:Vector.<ItemCard_Entry>) : void
      {
         var _loc5_:ItemCard_Entry = null;
         var _loc6_:uint = 0;
         var _loc2_:int = 0;
         var _loc3_:int = int(param1.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(param1[_loc4_] is ItemCard_MultiEntry)
            {
               _loc2_ += (param1[_loc4_] as ItemCard_MultiEntry).entryCount;
            }
            else if(param1[_loc4_] is ItemCard_ComponentsEntry)
            {
               _loc2_ += (param1[_loc4_] as ItemCard_ComponentsEntry).entryCount;
            }
            else
            {
               _loc2_++;
            }
            _loc4_++;
         }
         if(_loc2_ < this.m_BlankEntryFillTarget)
         {
            _loc6_ = uint(_loc2_);
            while(_loc6_ < this.m_BlankEntryFillTarget)
            {
               _loc5_ = new ItemCard_StandardEntry();
               _loc5_.PopulateEntry({
                  "text":"",
                  "value":""
               });
               param1.unshift(_loc5_);
               _loc6_++;
            }
         }
      }
      
      private function GetEntryType(param1:Object) : uint
      {
         var _loc2_:uint = this.ET_STANDARD;
         if(param1.text == "$val")
         {
            _loc2_ = this.ET_VALUE;
         }
         else if(param1.damageType == 10 || param1.entryType == this.ET_AMMO)
         {
            _loc2_ = this.ET_AMMO;
         }
         else if(param1.duration != null && param1.duration > 0)
         {
            _loc2_ = this.ET_TIMED_EFFECT;
         }
         else if(param1.components is Array && param1.components.length > 0)
         {
            _loc2_ = this.ET_COMPONENTS_LIST;
         }
         else if(param1.text == "$ATTACKMODE")
         {
            _loc2_ = this.ET_FIRE_MODE;
         }
         else if(param1.hideDifferenceValue == true)
         {
            _loc2_ = this.ET_HIDE_DIFFERENCE;
         }
         return _loc2_;
      }
      
      private function CreateEntry(param1:uint) : ItemCard_Entry
      {
         var _loc2_:ItemCard_Entry = null;
         switch(param1)
         {
            case this.ET_VALUE:
               if(this._showValueEntry)
               {
                  _loc2_ = new ItemCard_ValueEntry();
                  (_loc2_ as ItemCard_ValueEntry).currencyType = this._currencyType;
               }
               break;
            case this.ET_STANDARD:
               _loc2_ = new ItemCard_StandardEntry();
               break;
            case this.ET_AMMO:
               _loc2_ = new ItemCard_AmmoEntry();
               break;
            case this.ET_DMG_WEAP:
            case this.ET_DMG_ARMO:
               _loc2_ = new ItemCard_MultiEntry();
               if(this.m_EntrySpacingChanged)
               {
                  (_loc2_ as ItemCard_MultiEntry).entrySpacing = this.m_EntrySpacing;
               }
               break;
            case this.ET_TIMED_EFFECT:
               _loc2_ = new ItemCard_TimedEntry();
               break;
            case this.ET_COMPONENTS_LIST:
               _loc2_ = new ItemCard_ComponentsEntry();
               break;
            case this.ET_ITEM_DESCRIPTION:
               _loc2_ = new ItemCard_DescriptionEntry();
               break;
            case this.ET_LEGENDARY_AND_LEVEL:
               _loc2_ = new ItemCard_DurabilityEntry();
               break;
            case this.ET_ITEM_HEALTH:
               _loc2_ = new ItemCard_ItemHealthEntry();
               break;
            case this.ET_FIRE_MODE:
               _loc2_ = new ItemCard_FireModeEntry();
               break;
            case this.ET_HIDE_DIFFERENCE:
               _loc2_ = new ItemCard_HideDifferenceEntry();
         }
         return _loc2_;
      }
      
      public function HideItemHealth() : *
      {
         this.bItemHealthEnabled = false;
      }
   }
}

