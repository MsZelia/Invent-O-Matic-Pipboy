package
{
   import Shared.AS3.BSScrollingListEntry;
   import Shared.GlobalFunc;
   import flash.text.TextField;
   import scaleform.gfx.TextFieldEx;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol23")]
   public class WorldPetsListEntry extends BSScrollingListEntry
   {
      
      public static const ENTRY_INDENT:Number = 30;
      
      public var Name_tf:TextField;
      
      private var m_BaseX:Number;
      
      public function WorldPetsListEntry()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2,2,this.frame3,3,this.frame4,4,this.frame5,5,this.frame6,6,this.frame7,7,this.frame8,8,this.frame9,9,this.frame10,10,this.frame11,11,this.frame12);
         this.m_BaseX = x;
      }
      
      override public function SetEntryText(param1:Object, param2:String) : *
      {
         var _loc3_:* = null;
         x = this.m_BaseX + param1.level * ENTRY_INDENT;
         if(param1.isCategory())
         {
            _loc3_ = param1.expanded ? "expanded" : "collapsed";
         }
         else if(param1.data.FormID == 0)
         {
            _loc3_ = "none";
         }
         else if(param1.data.FormID == StatsPage_WorldPetsTab.SelectedFormID)
         {
            _loc3_ = "enabled";
         }
         else if(StatsPage_WorldPetsTab.SelectedFormID == 0 && StatsPage_WorldPetsTab.ActiveCampPets.indexOf(param1.data.FormID) >= 0)
         {
            _loc3_ = "camp";
         }
         else
         {
            _loc3_ = "disabled";
         }
         if(selected)
         {
            _loc3_ += "_selected";
         }
         gotoAndStop(_loc3_);
         TextFieldEx.setTextAutoSize(this.Name_tf,"shrink");
         if(param1.nodeName != undefined)
         {
            GlobalFunc.SetText(this.Name_tf,param1.nodeName,true);
         }
         else
         {
            GlobalFunc.SetText(this.Name_tf,"Unknown?",true);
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
      
      internal function frame5() : *
      {
         stop();
      }
      
      internal function frame6() : *
      {
         stop();
      }
      
      internal function frame7() : *
      {
         stop();
      }
      
      internal function frame8() : *
      {
         stop();
      }
      
      internal function frame9() : *
      {
         stop();
      }
      
      internal function frame10() : *
      {
         stop();
      }
      
      internal function frame11() : *
      {
         stop();
      }
      
      internal function frame12() : *
      {
         stop();
      }
   }
}

