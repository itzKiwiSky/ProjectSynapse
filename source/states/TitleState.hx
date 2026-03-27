package states;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.math.FlxMath;
import flixel.math.FlxPoint;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import internal.Conductor;
import internal.MusicSyncedState;

class TitleState extends MusicSyncedState
{
    var title:FlxSprite;
    var titleScale:Float = 3;
    var titleScaleStart:Float = 3;
    var titleScaleBeat:Float = 3.25;
    var titlePos:FlxPoint;
    var sexyBeat:Int = 0;
    
    function wave(low:Float, high:Float, time:Float, ?fn:Dynamic):Float
    {
        // Math.cos(t)
        if (fn == null)
            fn = function(t:Float):Float return return -Math.cos(t);
            
        return low + (fn(time) + 1) / 2 * (high - low);
    }
    
    override function create()
    {
        super.create();
        
        persistentUpdate = true;
        
        if (FlxG.sound.music == null)
            FlxG.sound.playMusic("assets/music/future_base.ogg", 1, true);
            
        Conductor.changeBPM(91);
        
        titlePos = new FlxPoint(0, 0);
        
        title = new FlxSprite();
        title.loadGraphic("assets/images/logo.png");
        title.scrollFactor.set(0, 0);
        title.scale.set(titleScale, titleScale);
        
        titlePos.x = (FlxG.width - title.width) / 2;
        titlePos.y = ((FlxG.height - title.height) / 2) - 150;
        
        title.setPosition(titlePos.x, titlePos.y);
        
        add(title);
        
        FlxTween.angle(title, -7, 7, 1.75, {
            type: PINGPONG,
            ease: FlxEase.sineInOut
        });
    }
    
    override function update(elapsed:Float)
    {
        Conductor.songPosition = FlxG.sound.music.time;
        
        super.update(elapsed);
        
        titleScale = FlxMath.lerp(titleScale, titleScaleStart, 0.076);
        title.scale.set(titleScale, titleScale);
        
        title.y = wave(titlePos.y - 30, titlePos.y + 60, FlxG.game.ticks / 1000); // <- divide this mf to get the actual seconds lmfao
    }
    
    override function onBeatHit()
    {
        sexyBeat++;
        
        if (sexyBeat < 16 || sexyBeat > 30)
        {
            if (sexyBeat % 2 == 0)
                titleScale = titleScaleBeat + 0.15;
        }
        else
            titleScale = titleScaleBeat;
    }
}
