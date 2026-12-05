#include <stdio.h>

__attribute__((constructor))
static void DSInspectConstructor(void) {
    FILE *f = fopen("/var/mobile/Documents/msg_inspect_marker.log", "a");
    if (f) {
        fprintf(f, "Constructor fired\n");
        fclose(f);
    }
}
