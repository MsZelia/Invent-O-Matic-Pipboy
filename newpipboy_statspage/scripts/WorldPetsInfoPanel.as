package
{
   import Shared.GlobalFunc;
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol294")]
   public class WorldPetsInfoPanel extends MovieClip
   {
      
      public static const MIN_LEVEL_BAR_WIDTH:Number = 5;
      
      public static const LEVEL_BAR_TEXT_MARGIN:Number = 10;
      
      public var HealthBar_mc:MovieClip;
      
      public var LevelBar_mc:MovieClip;
      
      public var LevelBarBack_mc:MovieClip;
      
      public var LevelLeft_tf:TextField;
      
      public var Name_tf:TextField;
      
      public var Health_tf:TextField;
      
      public var Damage_tf:TextField;
      
      private var m_HealthBarMaxWidth:Number;
      
      public function WorldPetsInfoPanel()
      {
         super();
         this.m_HealthBarMaxWidth = this.HealthBar_mc.width;
      }
      
      public function updateLevel(param1:uint, param2:Number, param3:uint) : *
      {
         var _loc4_:* = 0;
         if(param1 >= param3)
         {
            _loc4_ = 1;
            this.LevelLeft_tf.text = param3.toString();
         }
         else
         {
            _loc4_ = Math.max(Math.min(param2,1),0);
            this.LevelLeft_tf.text = param1.toString();
         }
         var _loc5_:Number = this.LevelBarBack_mc.x + this.LevelBarBack_mc.width;
         this.LevelBarBack_mc.x = this.LevelLeft_tf.x + this.LevelLeft_tf.textWidth + LEVEL_BAR_TEXT_MARGIN;
         this.LevelBar_mc.x = this.LevelBarBack_mc.x;
         var _loc6_:Number = Math.max(MIN_LEVEL_BAR_WIDTH,_loc5_ - this.LevelBarBack_mc.x);
         this.LevelBarBack_mc.width = _loc6_;
         this.LevelBar_mc.width = _loc6_ * _loc4_;
      }
      
      public function updateHealth(param1:Number, param2:uint, param3:uint) : *
      {
         this.HealthBar_mc.width = Math.max(Math.min(param1,1),0) * this.m_HealthBarMaxWidth;
         this.Health_tf.text = param2.toString() + "/" + param3.toString();
      }
      
      public function updateName(param1:String) : *
      {
         this.Name_tf.text = param1;
         GlobalFunc.TruncateSingleLineText(this.Name_tf);
      }
      
      public function updateDamage(param1:uint) : *
      {
         this.Damage_tf.text = param1.toString();
      }
   }
}

