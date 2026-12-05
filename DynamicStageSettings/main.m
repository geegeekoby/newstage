#import <Preferences/PSListController.h>
#import <Preferences/PSSpecifier.h>
#import <spawn.h>
#import <unistd.h>

// Preference bundle principal class for Dynamic Stage (arm64/arm64e, rootless).
// Loads the same inline items the plist-only page used (so every switch/list
// still works) and adds a safe Respring button that posix_spawns sbreload.
@interface DSRespringTarget : PSListController
@end

@implementation DSRespringTarget

static int DSRun(char *const argv[]) {
    pid_t pid = 0;
    int r = posix_spawn(&pid, argv[0], NULL, NULL, argv, NULL);
    if (r == 0) {
        int st = 0;
        waitpid(pid, &st, 0);
    }
    return r;
}

- (void)respring {
    char *const a1[] = {"/var/jb/usr/bin/sbreload", NULL};
    char *const a2[] = {"/usr/bin/sbreload", NULL};
    char *const a3[] = {"/usr/bin/killall", "-9", "SpringBoard", NULL};
    if (DSRun(a1) != 0)
        if (DSRun(a2) != 0)
            DSRun(a3);
}

static int DSCellType(NSString *s) {
    if (!s) return 0;
    if ([s isEqualToString:@"PSLinkCell"]) return 1;
    if ([s isEqualToString:@"PSLinkListCell"]) return 2;
    if ([s isEqualToString:@"PSSwitchCell"]) return 3;
    if ([s isEqualToString:@"PSButtonCell"]) return 4;
    return 0; // PSGroupCell
}

- (void)viewDidLoad {
    [super viewDidLoad];
    NSString *path = @"/var/jb/Library/PreferenceLoader/Preferences/DynamicStage/DynamicStage.plist";
    NSDictionary *root = [NSDictionary dictionaryWithContentsOfFile:path];
    NSArray *items = [root objectForKey:@"items"];
    NSMutableArray *specs = [NSMutableArray array];
    for (NSDictionary *d in items) {
        if (![d isKindOfClass:[NSDictionary class]]) continue;
        NSString *name = [d objectForKey:@"label"];
        PSSpecifier *spec = [PSSpecifier preferenceSpecifierNamed:name
                                                          target:self
                                                             set:NULL
                                                             get:NULL
                                                          detail:nil
                                                            cell:DSCellType([d objectForKey:@"cell"])
                                                            edit:nil];
        for (NSString *k in d) {
            if ([k isEqualToString:@"cell"]) continue;
            id v = [d objectForKey:k];
            if ([k isEqualToString:@"target"]) continue;
            if ([k isEqualToString:@"action"]) {
                [spec setProperty:@"respring" forKey:@"action"];
                [spec setTarget:self];
                continue;
            }
            [spec setProperty:v forKey:k];
        }
        [specs addObject:spec];
    }
    [self setSpecifiers:specs];
}

@end