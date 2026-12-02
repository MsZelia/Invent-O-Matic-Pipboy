package
{
   import Shared.AS3.BSScrollingListEntry;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol56")]
   public class WorldPetBuffListEntry extends BSScrollingListEntry
   {
      
      public var Name_tf:TextField;
      
      private var m_NameText:String;
      
      private var m_DescriptionText:String;
      
      public function WorldPetBuffListEntry()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2,2,this.frame3,3,this.frame4,4,this.frame5,5,this.frame6);
      }
      
      override public function SetEntryText(param1:Object, param2:String) : *
      {
         var _loc3_:* = null;
         if(param1.IsEquipped)
         {
            _loc3_ = "enabled";
         }
         else if(param1.IsDisabled)
         {
            _loc3_ = "disabled";
         }
         else
         {
            _loc3_ = "none";
         }
         if(selected)
         {
            _loc3_ += "_selected";
         }
         gotoAndStop(_loc3_);
         this.Name_tf.text = param1.Name;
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
   }
}

