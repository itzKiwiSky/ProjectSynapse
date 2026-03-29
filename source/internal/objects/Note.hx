package internal.objects;

import flixel.FlxSprite;
import flixel.graphics.FlxAsepriteUtil;

// typedef NoteType = Int;

enum NoteType
{
    NORMAL;
    BOMB;
    SAW;
}

typedef NoteStruct =
{
    var time:Float;
    var sustainTime:Float;
    var type:NoteType;
}

class Note extends FlxSprite
{
    public var time:Float = 0;
    public var noteType:NoteType = NoteType.NORMAL;
    
    public var wasHit:Bool = false;
    public var mustHit:Bool = true;
    public var canBeHit:Bool = false;
    public var tooLate:Bool = false;
    
    public var prevNote:Note;
    
    public var sustainLength:Float = 0;
    public var isSustain:Bool = false;
    public var isSustainNote:Bool = false;
    
    public function new(time:Float, type:NoteType, prev:Note, ?isSustain = false)
    {
        super();
        
        this.time = time;
        this.noteType = type;
        this.prevNote = prev;
        
        this.isSustain = isSustain;
        
        FlxAsepriteUtil.loadAseAtlas(this, "assets/images/notes.png", "assets/images/notes.json");
        FlxAsepriteUtil.addAseAtlasTagsByIndex(this, "assets/images/notes.json");
        
        if (isSustain)
        {
            if (sustainLength <= 0)
                animation.play("end");
            else
                animation.play("hold");
        }
        else
        {
            animation.getByName("idle").frameRate = 18;
            animation.play("idle");
        }
        
        scale.set(4, 4);
        updateHitbox();
    }
    
    override function update(elapsed:Float)
    {
        super.update(elapsed);
    }
}
