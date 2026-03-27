package internal.objects;

import flixel.FlxSprite;

typedef NoteType = Int;

class Note extends FlxSprite
{
    public function new(time:Float, lane:Int, type:NoteType, prev:Note)
    {
        super();
    }
}
