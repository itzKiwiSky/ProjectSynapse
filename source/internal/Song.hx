package internal;

import internal.objects.Lane;

typedef SongMeta =
{
    var bpm:Float;
    var scrollSpeed:Float;
    var songStartOffset:Float;
    var title:String;
    var songID:String;
    var artist:String;
    var songEnding:Float;
    var laneCount:Int;
}

typedef SongData =
{
    var meta:SongMeta;
    var lanes:Array<Lane>;
    var events:Array<Dynamic>;
}

class Song
{
    public function new() {}
}
