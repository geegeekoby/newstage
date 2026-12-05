#!/bin/bash
# Filter and translate Mach-O/Apple flags for GNU ld, ensuring -shared is passed if -F or framework paths are present
args=("-shared")
skip_next=0
for arg in "$@"; do
    if [ "$skip_next" -eq 1 ]; then
        skip_next=0
        continue
    fi
    if [ "$arg" = "-m" ] || [ "$arg" = "-mllvm" ] || [ "$arg" = "-arch" ] || [ "$arg" = "-iphoneos_version_min" ] || [ "$arg" = "-syslibroot" ] || [ "$arg" = "-segalign" ]; then
        skip_next=1
        continue
    fi
    case "$arg" in
        -multiply_defined*|-dead_strip_dylibs|-flat_namespace|-twolevel_namespace|-dynamic|-exported_symbols_list*|-install_name*|-dylib|-arch*|-dylib_install_name*|-iphoneos_version_min*|-syslibroot*|-segalign*)
            continue
            ;;
    esac
    args+=("$arg")
done
exec /usr/bin/ld "${args[@]}"
