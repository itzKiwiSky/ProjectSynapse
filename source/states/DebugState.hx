package states;

import flixel.FlxG;
import flixel.addons.sound.FlxMixer;
import flixel.sound.FlxSound;
import flixel.text.FlxText;
import internal.MusicSyncedState;

class DebugState extends MusicSyncedState
{
    var mixer:FlxMixer;
    var masterVolumeIndicator:FlxText;
    var channelSFXVolume:FlxText;
    var musicChannelVolume:FlxText;
    var curSelectedItem:Int = 0;
    
    override function create()
    {
        super.create();
        
        // new mixer instance
        mixer = new FlxMixer();
        
        // load our sounds //
        var sound:FlxSound = new FlxSound();
        sound.loadEmbedded("assets/sounds/jump.ogg");
        var music:FlxSound = new FlxSound();
        music.loadStream("assets/music/tutorial.ogg");
        
        // add it to the mixer storage //
        mixer.addSound("test", sound);
        mixer.addSound("music", music);
        
        // create each channel
        mixer.addChannel("music");
        mixer.addChannel("sfx");
        
        mixer.masterVolume = 1;
        
        // assign and play a sound on a channel //
        mixer.playChannel("music", "music");
        
        masterVolumeIndicator = new FlxText();
        masterVolumeIndicator.size = 40;
        masterVolumeIndicator.text = 'Master Volume: ${mixer.masterVolume}';
        masterVolumeIndicator.screenCenter();
        masterVolumeIndicator.y -= 200;
        masterVolumeIndicator.color = 0xFFFF0000;
        
        channelSFXVolume = new FlxText();
        channelSFXVolume.size = 40;
        channelSFXVolume.screenCenter();
        channelSFXVolume.y += 100;
        
        musicChannelVolume = new FlxText();
        musicChannelVolume.size = 40;
        musicChannelVolume.screenCenter();
        musicChannelVolume.y += 200;
        
        add(masterVolumeIndicator);
        add(channelSFXVolume);
        add(musicChannelVolume);
        
        add(mixer);
    }
    
    override function update(elapsed:Float)
    {
        super.update(elapsed);
        
        masterVolumeIndicator.text = 'Master Volume: ${mixer.masterVolume}';
        channelSFXVolume.text = 'SFX Volume: ${mixer.getChannelVolume("sfx")}';
        musicChannelVolume.text = 'Music Volume: ${mixer.getChannelVolume("music")}';
        
        if (FlxG.keys.justPressed.SPACE)
            mixer.playChannel("sfx", "test");
            
        if (FlxG.keys.justPressed.UP)
        {
            curSelectedItem--;
            if (curSelectedItem < 1)
                curSelectedItem = 3;
        }
        if (FlxG.keys.justPressed.DOWN)
        {
            curSelectedItem++;
            if (curSelectedItem > 3)
                curSelectedItem = 1;
        }
        
        if (curSelectedItem == 1)
        {
            masterVolumeIndicator.color = 0xFFFF0000;
            channelSFXVolume.color = 0xFFFFFFFF;
            musicChannelVolume.color = 0xFFFFFFFF;
            
            if (FlxG.keys.justPressed.RIGHT)
                mixer.masterVolume += 0.1;
                
            if (FlxG.keys.justPressed.LEFT)
                mixer.masterVolume -= 0.1;
        }
        else if (curSelectedItem == 2)
        {
            masterVolumeIndicator.color = 0xFFFFFFFF;
            channelSFXVolume.color = 0xFFFF0000;
            musicChannelVolume.color = 0xFFFFFFFF;
            
            if (FlxG.keys.justPressed.RIGHT)
                mixer.setChannelVolume("sfx", mixer.getChannelVolume("sfx") + 0.1);
                
            if (FlxG.keys.justPressed.LEFT)
                mixer.setChannelVolume("sfx", mixer.getChannelVolume("sfx") - 0.1);
        }
        else if (curSelectedItem == 3)
        {
            masterVolumeIndicator.color = 0xFFFFFFFF;
            channelSFXVolume.color = 0xFFFFFFFF;
            musicChannelVolume.color = 0xFFFF0000;
            
            if (FlxG.keys.justPressed.RIGHT)
                mixer.setChannelVolume("music", mixer.getChannelVolume("music") + 0.1);
                
            if (FlxG.keys.justPressed.LEFT)
                mixer.setChannelVolume("music", mixer.getChannelVolume("music") - 0.1);
        }
    }
}
