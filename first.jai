#run {
    set_build_options_dc(.{do_output = false});

    args := get_build_options().compile_time_command_line;

    target_x64     := array_find(args, "-x64");
    target_arm     := array_find(args, "-arm64");
    target_os_win  := array_find(args, "-WIN");
    target_os_macos  := array_find(args, "-MACOS");

    cpu_target := CPU;
    os_target  := OS;

    if target_os_win then os_target = .WINDOWS;
    if target_os_macos then os_target = .MACOS;

    if target_x64  cpu_target = .X64;
    if target_arm  cpu_target = .ARM64;

    log("Compiling for % %", os_target, cpu_target);

    build_output_directory := "";

    w := compiler_create_workspace("Target workspace");
    options := get_build_options(w);
    copy_commonly_propagated_fields(get_build_options(), *options);
    options.cpu_target = cpu_target;
    options.os_target  = os_target;
    if cpu_target == .ARM64 {
        options.backend = .LLVM;
        options.llvm_options.target_system_features = "+lse";
    }

    options.output_executable_name = "maybe_bug";

    options.output_path = build_output_directory;

    set_build_options(options, w);

    compiler_begin_intercept(w);
    add_build_file("main.jai", w);
    compiler_end_intercept(w);
};


#import "Basic";
#import "Compiler";
#import "File";
#import "File_Utilities";
#import "String";
