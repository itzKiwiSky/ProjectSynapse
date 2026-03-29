package internal.objects;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.FlxAsepriteUtil;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.group.FlxSpriteGroup;
import flixel.util.FlxColor;

class Lane extends FlxSpriteGroup
{
    var notes:FlxTypedGroup<Note>;
    
    public function new()
    {
        super(0, 0);
        
        var line:FlxSprite = new FlxSprite();
        
        var hitSpr:FlxSprite = line.clone();
        hitSpr.makeGraphic(1, 1, FlxColor.WHITE);
        // hitSpr.scale.set(64, 64);
        hitSpr.setGraphicSize(64, 64);
        hitSpr.updateHitbox();
        
        add(hitSpr);
        
        var line:FlxSprite = new FlxSprite();
        line.makeGraphic(1, 1, FlxColor.WHITE);
        // line.scale.set(FlxG.width, 5);
        line.setGraphicSize(FlxG.width, 5);
        line.setPosition(hitSpr.width + 24, hitSpr.height * 0.5 - line.width * 0.5);
        line.updateHitbox();
        
        add(line);
        
        this.notes = new FlxTypedGroup<Note>();
        
        // updateHitbox();
    }
    
    override function update(elapsed:Float)
    {
        super.update(elapsed);
    }
}
