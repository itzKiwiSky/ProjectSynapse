package backend;

import flixel.graphics.FlxGraphic;
import openfl.display.BitmapData;
import openfl.media.Sound;
import openfl.utils.Assets as OpenFlAssets;

class AssetManager
{
    private static var images:Map<String, FlxGraphic> = new Map<String, FlxGraphic>();
    private static var sounds:Map<String, Sound> = new Map<String, Sound>();
    private static var music:Map<String, Sound> = new Map<String, Sound>();
    
    public static function addImage(key:String, path:String)
    {
        var data:BitmapData = OpenFlAssets.getBitmapData(path);
        var graphic:FlxGraphic = FlxGraphic.fromBitmapData(data);
        graphic.persist = true;
        graphic.destroyOnNoUse = false;
        images.set(key, graphic);
    }
    
    public static function addSound(key:String, path:String)
    {
        var snd:Sound = OpenFlAssets.getSound(path);
        sounds.set(key, snd);
    }
    
    public static function addMusic(key:String, path:String)
    {
        var snd:Sound = OpenFlAssets.getSound(path);
        music.set(key, snd);
    }
    
    public static inline function getSound(key:String):Sound
    {
        return sounds.get(key);
    }
}
