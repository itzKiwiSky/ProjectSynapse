package;

import flixel.FlxG;
import flixel.FlxGame;
import openfl.display.Sprite;
import states.DebugState;
import states.PlayState;
import states.TitleState;

class Main extends Sprite
{
    public function new()
    {
        super();
        
        var windowWidth:Int = 1280;
        var windowHeight:Int = 720;
        var drawUpdateRate:Int = 144;
        var skipSplash:Bool = true;
        var game:FlxGame = new FlxGame(windowWidth, windowHeight, DebugState, drawUpdateRate, drawUpdateRate, skipSplash);
        
        addChild(game);
        FlxG.autoPause = false;
    }
}
