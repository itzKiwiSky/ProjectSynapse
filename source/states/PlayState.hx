package states;

import flixel.FlxSprite;
import flixel.FlxState;
import flixel.group.FlxGroup;
import flixel.text.FlxText;
import internal.MusicSyncedState;
import internal.objects.Lane;
import internal.objects.Note;

class PlayState extends MusicSyncedState
{
    var notes:FlxGroup;
    
    override public function create()
    {
        super.create();
        
        var note:Note = new Note(0, NoteType.NORMAL, null, true);
        note.screenCenter();
        add(note);
        
        add(new Lane());
    }
    
    function generateNotes():Void
    {
        notes = new FlxGroup();
        
        add(notes);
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
