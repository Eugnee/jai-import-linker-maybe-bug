rAudioBuffer :: struct {}
rAudioProcessor :: struct {}

AudioStream :: struct {
    buffer:     *rAudioBuffer; // Pointer to internal data used by the audio system
    processor:  *rAudioProcessor; // Pointer to internal data processor, useful for audio effects

    sampleRate: u32; // Frequency (samples per second)
    sampleSize: u32; // Bit depth (bits per sample): 8, 16, 32 (24 not supported)
    channels:   u32; // Number of channels (1-mono, 2-stereo, ...)
}

// Sound
Sound :: struct {
    stream:     AudioStream; // Audio stream
    frameCount: u32; // Total number of frames (considering channels)
}
StopSound :: (sound: Sound) -> void #foreign raylib;
SetSoundVolume :: (sound: Sound, volume: float) -> void #foreign raylib;
LoadSound :: (fileName: *u8) -> Sound #foreign raylib;

// only conflicted functions
InitWindow :: (width: s32, height: s32, title: *u8) -> void #foreign raylib;
CloseWindow :: () -> void #foreign raylib;
PlaySound :: (sound: Sound) -> void #foreign raylib;



#scope_file

#import "Basic"; // For assert, push_context
// but I deleted all them here


user32  :: #system_library,link_always "user32";
gdi32   :: #system_library,link_always "gdi32";
shell32 :: #system_library,link_always "shell32";
winmm   :: #system_library,link_always "winmm";

raylib :: #library,no_dll "lib/windows/raylib";

