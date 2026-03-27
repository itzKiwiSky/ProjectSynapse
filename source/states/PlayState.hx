package states;

import flixel.FlxSprite;
import flixel.FlxState;
import flixel.text.FlxText;
import internal.MusicSyncedState;
import internal.objects.Note;

class PlayState extends MusicSyncedState
{
    override public function create()
    {
        super.create();
        
        var note:Note = new Note(0, 0, null);
        note.screenCenter();
        add(note);
    }
    
    override public function update(elapsed:Float)
    {
        super.update(elapsed);
    }
    
    override function onBeatHit()
    {
        // super.onBeatHit();
    }
}
