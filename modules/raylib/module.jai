#if OS == .WINDOWS {
    // looks like OS check loads some windows system libs that start conflicting with raylib
    // if comment this one, and uncomment line 7, app will compile
    #load "windows.jai";
}

// #load "windows.jai";
