package
{
   import Shared.EnumHelper;
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol477")]
   public class NewPaperDoll extends MovieClip
   {
      
      public var Helmet_mc:MovieClip;
      
      public var LeftLeg_mc:MovieClip;
      
      public var LeftArm_mc:MovieClip;
      
      public var Torso_mc:MovieClip;
      
      public var Goggles_mc:MovieClip;
      
      public var GasMask_mc:MovieClip;
      
      public var RightLeg_mc:MovieClip;
      
      public var RightArm_mc:MovieClip;
      
      public var HeadResist_mc:PaperDollResistEntry;
      
      public var TorsoResist_mc:PaperDollResistEntry;
      
      public var LArmResist_mc:PaperDollResistEntry;
      
      public var RArmResist_mc:PaperDollResistEntry;
      
      public var LLegResist_mc:PaperDollResistEntry;
      
      public var RLegResist_mc:PaperDollResistEntry;
      
      private const IDX_UNDERWEAR:uint = EnumHelper.GetEnum(0);
      
      private const IDX_LEFT_LEG:uint = EnumHelper.GetEnum();
      
      private const IDX_RIGHT_LEG:uint = EnumHelper.GetEnum();
      
      private const IDX_LEFT_ARM:uint = EnumHelper.GetEnum();
      
      private const IDX_RIGHT_ARM:uint = EnumHelper.GetEnum();
      
      private const IDX_TORSO:uint = EnumHelper.GetEnum();
      
      private const IDX_HELMET:uint = EnumHelper.GetEnum();
      
      private const IDX_GOGGLES:uint = EnumHelper.GetEnum();
      
      private const IDX_GAS_MASK:uint = EnumHelper.GetEnum();
      
      private const UNDERWEAR_NONE:uint = 0;
      
      private const UNDERWEAR_GENERIC:uint = 0;
      
      private const UNDERWEAR_VAULT:uint = 0;
      
      private var m_DisplayedDamageType:uint = 0;
      
      private var m_SlotResists:Array;
      
      private var m_Slots:Array;
      
      private var m_UnderwearType:uint;
      
      public function NewPaperDoll()
      {
         super();
         addFrameScript(0,this.frame1);
         this.m_Slots = new Array();
         this.m_UnderwearType = 0;
      }
      
      public function get slots() : Array
      {
         return this.m_Slots;
      }
      
      public function set slots(param1:Array) : void
      {
         this.m_Slots = param1;
      }
      
      public function set underwearType(param1:uint) : *
      {
         this.m_UnderwearType = param1;
      }
      
      public function set slotResists(param1:Array) : *
      {
         this.m_SlotResists = param1;
      }
      
      public function onDataChange() : *
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         if(this.m_Slots.length > 0 && this.m_SlotResists != null)
         {
            gotoAndStop(this.m_UnderwearType + 1);
            if(this.m_Slots[this.IDX_LEFT_LEG])
            {
               this.LeftLeg_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.LeftLeg_mc.gotoAndStop("Shown");
            }
            this.LeftLeg_mc.visible = Boolean(this.m_Slots[this.IDX_LEFT_LEG]) || Boolean(this.m_SlotResists[this.IDX_LEFT_LEG].HasTypeValue);
            if(this.m_Slots[this.IDX_RIGHT_LEG])
            {
               this.RightLeg_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.RightLeg_mc.gotoAndStop("Shown");
            }
            this.RightLeg_mc.visible = Boolean(this.m_Slots[this.IDX_RIGHT_LEG]) || Boolean(this.m_SlotResists[this.IDX_RIGHT_LEG].HasTypeValue);
            if(this.m_Slots[this.IDX_LEFT_ARM])
            {
               this.LeftArm_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.LeftArm_mc.gotoAndStop("Shown");
            }
            this.LeftArm_mc.visible = Boolean(this.m_Slots[this.IDX_LEFT_ARM]) || Boolean(this.m_SlotResists[this.IDX_LEFT_ARM].HasTypeValue);
            if(this.m_Slots[this.IDX_RIGHT_ARM])
            {
               this.RightArm_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.RightArm_mc.gotoAndStop("Shown");
            }
            this.RightArm_mc.visible = Boolean(this.m_Slots[this.IDX_RIGHT_ARM]) || Boolean(this.m_SlotResists[this.IDX_RIGHT_ARM].HasTypeValue);
            if(this.m_Slots[this.IDX_TORSO])
            {
               this.Torso_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.Torso_mc.gotoAndStop("Shown");
            }
            this.Torso_mc.visible = Boolean(this.m_Slots[this.IDX_TORSO]) || Boolean(this.m_SlotResists[this.IDX_TORSO].HasTypeValue);
            if(this.m_Slots[this.IDX_HELMET])
            {
               this.Helmet_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.Helmet_mc.gotoAndStop("Shown");
            }
            this.Helmet_mc.visible = Boolean(this.m_Slots[this.IDX_HELMET]) || Boolean(this.m_SlotResists[this.IDX_HELMET].HasTypeValue);
            if(this.m_Slots[this.IDX_GOGGLES])
            {
               this.Goggles_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.Goggles_mc.gotoAndStop("Shown");
            }
            this.Goggles_mc.visible = Boolean(this.m_Slots[this.IDX_GOGGLES]) || Boolean(this.m_SlotResists[this.IDX_GOGGLES].HasTypeValue);
            if(this.m_Slots[this.IDX_GAS_MASK])
            {
               this.GasMask_mc.gotoAndPlay("Animate");
            }
            else
            {
               this.GasMask_mc.gotoAndStop("Shown");
            }
            this.GasMask_mc.visible = Boolean(this.m_Slots[this.IDX_GAS_MASK]) || Boolean(this.m_SlotResists[this.IDX_GAS_MASK].HasTypeValue);
            _loc1_ = this.getSlotResist(this.IDX_UNDERWEAR);
            _loc2_ = _loc1_ / 5;
            _loc3_ = _loc1_ % 5;
            _loc4_ = 0;
            _loc4_ = this.getSlotResist(this.IDX_HELMET);
            _loc4_ = _loc4_ + this.getSlotResist(this.IDX_GOGGLES);
            _loc4_ = _loc4_ + this.getSlotResist(this.IDX_GAS_MASK);
            this.HeadResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            _loc4_ = this.getSlotResist(this.IDX_TORSO);
            _loc4_ = _loc4_ + _loc2_;
            _loc4_ = _loc4_ + _loc3_;
            this.TorsoResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            _loc4_ = this.getSlotResist(this.IDX_LEFT_ARM);
            _loc4_ = _loc4_ + _loc2_;
            this.LArmResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            _loc4_ = this.getSlotResist(this.IDX_RIGHT_ARM);
            _loc4_ = _loc4_ + _loc2_;
            GlobalFunc.TraceFunction(false,_loc4_);
            this.RArmResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            _loc4_ = this.getSlotResist(this.IDX_LEFT_LEG);
            _loc4_ = _loc4_ + _loc2_;
            this.LLegResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            _loc4_ = this.getSlotResist(this.IDX_RIGHT_LEG);
            _loc4_ = _loc4_ + _loc2_;
            this.RLegResist_mc.setData(this.m_DisplayedDamageType,_loc4_);
            visible = true;
         }
         else
         {
            visible = false;
         }
      }
      
      private function getSlotResist(param1:uint) : Number
      {
         var _loc3_:Object = null;
         var _loc2_:Number = 0;
         for each(_loc3_ in this.m_SlotResists[param1].DamageTypes)
         {
            if(_loc3_.Type == this.m_DisplayedDamageType)
            {
               _loc2_ = Number(_loc3_.Value);
            }
         }
         return _loc2_;
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}

