package
{
   import Shared.AS3.BSScrollingListEntry;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol237")]
   public class SpecialListEntry extends BSScrollingListEntry
   {
      
      public var Name_tf:TextField;
      
      public var Value_tf:TextField;
      
      public function SpecialListEntry()
      {
         super();
         addFrameScript(0,this.frame1,1,this.frame2);
      }
      
      override public function SetEntryText(param1:Object, param2:String) : *
      {
         gotoAndStop(selected ? "selected" : "unselected");
         this.Name_tf.text = param1.Type;
         var _loc3_:* = "";
         if(param1.isBonus != 0)
         {
            if(param1.isBonus < 0)
            {
               _loc3_ += "( - ) ";
            }
            else if(param1.isBonus > 0)
            {
               _loc3_ += "( + ) ";
            }
         }
         _loc3_ += param1.Score.toString();
         this.Value_tf.text = _loc3_;
      }
      
      internal function frame1() : *
      {
         stop();
      }
      
      internal function frame2() : *
      {
         stop();
      }
   }
}

