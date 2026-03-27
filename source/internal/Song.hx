package internal;

typedef SongMeta =
{
    var bpm:Float;
    var scrollSpeed:Float;
    var songStartOffset:Float;
    var song:String;
    var artist:String;
    var songEnding:Float;
}

typedef SongData =
{
    var meta:SongMeta;
}

class Song
{
    public function new() {}
}
