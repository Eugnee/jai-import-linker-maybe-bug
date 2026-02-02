// let's assume we have some funcs inside our module that use RL conflicted functions
play_sound :: (sound: RL.Sound, volume := 1.0) {
    // comment any of this calls and it will compile
    RL.SetSoundVolume(sound, volume);
    RL.PlaySound(sound);
}


#scope_module
RL :: #import "raylib";
#import "Basic";
