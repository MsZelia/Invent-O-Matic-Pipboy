package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import scaleform.gfx.TextFieldEx;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol219")]
   public class NewActiveEffectsEntry extends MovieClip
   {
      
      private static const DEFAULT_TEXT_SIZE:uint = 28;
      
      public var Source_tf:TextField;
      
      public var Effects_tf:TextField;
      
      private var m_ExtraTextfields:Array;
      
      private var m_DefaultTextFormat:TextFormat;
      
      public function NewActiveEffectsEntry()
      {
         super();
         this.m_ExtraTextfields = new Array();
         this.m_DefaultTextFormat = this.Effects_tf.getTextFormat();
         this.m_DefaultTextFormat.font = "$MAIN_Font_Bold";
         this.m_DefaultTextFormat.size = DEFAULT_TEXT_SIZE;
         this.m_DefaultTextFormat.color = 16777215;
         TextFieldEx.setTextAutoSize(this.Effects_tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
         TextFieldEx.setTextAutoSize(this.Source_tf,TextFieldEx.TEXTAUTOSZ_SHRINK);
      }
      
      public function SetEffects(param1:Array, param2:String, param3:String) : *
      {
         var _loc7_:Object = null;
         var _loc8_:TextField = null;
         var _loc4_:* = 0;
         while(_loc4_ < this.m_ExtraTextfields.length)
         {
            this.removeChild(this.m_ExtraTextfields[_loc4_]);
            _loc4_++;
         }
         this.m_ExtraTextfields = new Array();
         var _loc5_:Boolean = true;
         var _loc6_:* = 0;
         for each(_loc7_ in param1)
         {
            if(_loc7_.Label != "")
            {
               if(_loc5_)
               {
                  _loc5_ = false;
                  this.Effects_tf.text = this.setLabel(_loc7_);
                  _loc6_ = this.Effects_tf.y + this.Effects_tf.height;
                  this.Source_tf.text = param3 != "" ? param2 + " (" + param3 + "):" : param2 + ":";
               }
               else
               {
                  _loc8_ = new TextField();
                  _loc8_.setTextFormat(this.m_DefaultTextFormat);
                  TextFieldEx.setTextAutoSize(_loc8_,TextFieldEx.TEXTAUTOSZ_SHRINK);
                  _loc8_.text = this.setLabel(_loc7_);
                  this.addChild(_loc8_);
                  _loc8_.x = this.Effects_tf.x;
                  _loc8_.y = _loc6_;
                  _loc8_.width = this.Effects_tf.width;
                  _loc8_.height = this.Effects_tf.height;
                  _loc6_ = _loc8_.y + _loc8_.height;
                  this.m_ExtraTextfields.push(_loc8_);
               }
            }
         }
      }
      
      private function setLabel(param1:Object) : String
      {
         var _loc2_:String = null;
         if(param1.MagnitudeText != "" && (param1.Label as String).search(/\d/) == -1)
         {
            _loc2_ = param1.MagnitudeText + " " + param1.Label;
         }
         else
         {
            _loc2_ = param1.Label;
         }
         return _loc2_;
      }
   }
}

