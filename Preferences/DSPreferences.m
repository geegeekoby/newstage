#import "DSPreferences.h"
#import <notify.h>

static NSString *const kDSPreferencePath = @"/var/mobile/Library/Preferences/" kDSPreferenceDomain @".plist";
static NSString *const kDSAppDefaultsPath = @"/Library/Application Support/DynamicStage/defaults.plist";
static const NSInteger kDSMaxRecents = 12;
static NSDictionary *gDSStatus825 = nil;

@implementation DSPreferences {
    NSDictionary *_settings;
    NSDictionary *_appDefaults;
    NSDictionary *_state;
    dispatch_queue_t _queue;
    BOOL _observing;
}

+ (instancetype)sharedPreferences {
    static DSPreferences *shared;
    static dispatch_once_t token;
    dispatch_once(&token, ^{
        shared = [[DSPreferences alloc] init];
    });
    return shared;
}

- (instancetype)init {
    if ((self = [super init])) {
        _queue = dispatch_queue_create("com.recreated.dynamicstage.prefs", DISPATCH_QUEUE_SERIAL);
        [self reload];
    }
    return self;
}

#pragma mark - Loading

// The rootless prefix only matters for files we ship; preference plists always
// live in the real /var/mobile.
- (NSString *)resolvedPath:(NSString *)path {
    if ([path hasPrefix:@"/var/mobile"]) return path;
    NSString *prefixed = [@"/var/jb" stringByAppendingString:path];
    if ([[NSFileManager defaultManager] fileExistsAtPath:prefixed]) return prefixed;
    return path;
}

// Settings writes through CFPreferences, which keeps values of its own for a while
// before the file on disk catches up - so a reload prompted by the notification
// Settings posts as it writes can easily read the file as it was before. Ask
// CFPreferences first, where the answer is current; the file is what remains
// readable in a process the sandbox keeps away from another app's domain.
- (NSDictionary *)storedSettings {
    CFArrayRef keys = CFPreferencesCopyKeyList((CFStringRef)kDSPreferenceDomain,
                                               kCFPreferencesCurrentUser,
                                               kCFPreferencesAnyHost);
    if (keys) {
        NSDictionary *live = CFBridgingRelease(CFPreferencesCopyMultiple(keys,
                                                                        (CFStringRef)kDSPreferenceDomain,
                                                                        kCFPreferencesCurrentUser,
                                                                        kCFPreferencesAnyHost));
        CFRelease(keys);
        if (live.count > 0) return live;
    }
    return [NSDictionary dictionaryWithContentsOfFile:kDSPreferencePath];
}

- (void)reload {
    NSDictionary *settings = [self storedSettings] ?: @{};
    NSDictionary *defaults = [NSDictionary dictionaryWithContentsOfFile:[self resolvedPath:kDSAppDefaultsPath]] ?: @{};
    NSDictionary *state = [NSDictionary dictionaryWithContentsOfFile:kDSSharedStatePath] ?: @{};
    dispatch_sync(_queue, ^{
        _settings = settings;
        _appDefaults = defaults;
        _state = state;
    });
}

- (void)startObserving {
    if (_observing) return;
    _observing = YES;
    int token = 0;
    notify_register_dispatch(kDSPreferencesChangedNotification, &token, dispatch_get_main_queue(), ^(int t) {
        [self reload];
    });
    int appToken = 0;
    notify_register_dispatch(kDSAppInfoChangedNotification, &appToken, dispatch_get_main_queue(), ^(int t) {
        [self reload];
    });
}

- (id)valueForKey:(NSString *)key fallback:(id)fallback {
    __block id value = nil;
    dispatch_sync(_queue, ^{
        value = _settings[key];
    });
    return value ?: fallback;
}

#pragma mark - Global settings

- (BOOL)enabled {
    return [[self valueForKey:kDSPrefEnabled fallback:@YES] boolValue];
}

- (BOOL)showOpenAppIcon {
    return [[self valueForKey:kDSPrefShowOpenAppIcon fallback:@YES] boolValue];
}

// Off by default: the first thing anyone does with this installed is pull the
// corner on the home screen, and a stage that does nothing there reads as a tweak
// that does not work at all.
- (BOOL)disableOnHomeScreen {
    return [[self valueForKey:kDSPrefDisableOnHomeScreen fallback:@NO] boolValue];
}

- (DSAppearance)appearance {
    return (DSAppearance)[[self valueForKey:kDSPrefAppearance fallback:@(DSAppearanceAuto)] integerValue];
}

- (DSGestureMode)gestureMode {
    return (DSGestureMode)[[self valueForKey:kDSPrefUseModernGesture fallback:@(DSGestureModeSystem)] integerValue];
}

- (NSArray<NSString *> *)pinnedApplications {
    NSArray *pinned = [self valueForKey:kDSPrefPinnedApplications fallback:nil];
    if (![pinned isKindOfClass:NSArray.class]) {
        pinned = @[ @"com.apple.Music", @"com.apple.mobilesafari", @"com.apple.DocumentsApp", @"com.apple.mobilemail" ];
    }
    return pinned;
}

- (NSInteger)pinnedRows {
    NSInteger rows = [[self valueForKey:kDSPrefPinnedRows fallback:@2] integerValue];
    return rows == 3 ? 3 : 2;
}

- (CGFloat)scale {
    CGFloat scale = [[self valueForKey:kDSPrefScale fallback:@1.0] doubleValue];
    return MIN(MAX(scale, 0.8), 1.4);
}

- (DSAutoKill)autoKill {
    return (DSAutoKill)[[self valueForKey:kDSPrefAutoKill fallback:@(DSAutoKillOnClose)] integerValue];
}

- (BOOL)introShown {
    return [[self valueForKey:kDSPrefIntroShown fallback:@NO] boolValue];
}

// Through CFPreferences, the same way Settings writes, because that is where the
// values are read from: a key written straight to the file would be invisible for
// as long as CFPreferences has anything of its own to say about this domain, and
// the walkthrough would come back every time the stage is opened.
- (void)setIntroShown:(BOOL)shown {
    CFPreferencesSetAppValue((CFStringRef)kDSPrefIntroShown,
                             (__bridge CFNumberRef)@(shown),
                             (CFStringRef)kDSPreferenceDomain);
    CFPreferencesAppSynchronize((CFStringRef)kDSPreferenceDomain);
    [self reload];
}

#pragma mark - Per application settings

- (NSDictionary *)settingsForApplication:(NSString *)bundleIdentifier {
    if (bundleIdentifier.length == 0) return @{};
    __block NSDictionary *fromDefaults = nil;
    __block NSDictionary *fromUser = nil;
    dispatch_sync(_queue, ^{
        fromDefaults = _appDefaults[bundleIdentifier];
        fromUser = _settings[bundleIdentifier];
    });
    if (![fromDefaults isKindOfClass:NSDictionary.class]) fromDefaults = nil;
    if (![fromUser isKindOfClass:NSDictionary.class]) fromUser = nil;
    if (!fromDefaults) return fromUser ?: @{};
    if (!fromUser) return fromDefaults;

    NSMutableDictionary *merged = [fromDefaults mutableCopy];
    [merged addEntriesFromDictionary:fromUser];
    return merged;
}

- (BOOL)isApplicationDisabled:(NSString *)bundleIdentifier {
    return [[self settingsForApplication:bundleIdentifier][kDSAppPrefDisabled] boolValue];
}

- (DSLaunchType)launchTypeForApplication:(NSString *)bundleIdentifier {
    NSNumber *type = [self settingsForApplication:bundleIdentifier][kDSAppPrefLaunchType];
    if (![type isKindOfClass:NSNumber.class]) return DSLaunchTypePhone;
    return type.integerValue == DSLaunchTypePad ? DSLaunchTypePad : DSLaunchTypePhone;
}

- (BOOL)landscapeDisabledForApplication:(NSString *)bundleIdentifier {
    return [[self settingsForApplication:bundleIdentifier][kDSAppPrefDisableLandscape] boolValue];
}

- (BOOL)backgroundsOnMinimize:(NSString *)bundleIdentifier {
    return [[self settingsForApplication:bundleIdentifier][kDSAppPrefBackgroundOnMinimize] boolValue];
}

#pragma mark - Recents

- (NSArray<NSString *> *)recentApplications {
    __block NSArray *recents = nil;
    dispatch_sync(_queue, ^{
        recents = _state[@"recents"];
    });
    return [recents isKindOfClass:NSArray.class] ? recents : @[];
}

- (void)noteApplicationOpened:(NSString *)bundleIdentifier {
    if (bundleIdentifier.length == 0) return;
    NSMutableArray *recents = [[self recentApplications] mutableCopy];
    [recents removeObject:bundleIdentifier];
    [recents insertObject:bundleIdentifier atIndex:0];
    while (recents.count > kDSMaxRecents) [recents removeLastObject];

    NSMutableDictionary *state = [([NSDictionary dictionaryWithContentsOfFile:kDSSharedStatePath] ?: @{}) mutableCopy];
    state[@"recents"] = recents;
    [state writeToFile:kDSSharedStatePath atomically:YES];
    dispatch_sync(_queue, ^{
        _state = state;
    });
}

#pragma mark - 918 edge-pill preferences

- (void)setPinnedApplications825:(NSArray<NSString *> *)pinned {
    if (![NSThread isMainThread]) return;
    if (![pinned isKindOfClass:NSArray.class]) return;
    CFPreferencesSetAppValue((CFStringRef)kDSPrefPinnedApplications,
                             (__bridge CFTypeRef)pinned,
                             (CFStringRef)kDSPreferenceDomain);
    CFPreferencesAppSynchronize((CFStringRef)kDSPreferenceDomain);
    [self reload];
    dispatch_sync(_queue, ^{
        notify_post(kDSPreferencesChangedNotification);
    });
}

// Which half of the split a card prefers for a bundle id: -1 unknown, 0/1 half.
- (NSInteger)cardPreference831:(NSString *)bundleIdentifier {
    if (bundleIdentifier.length == 0) return -1;
    id prefs = [self valueForKey:kDSPrefCardPreference831 fallback:nil];
    if (![prefs isKindOfClass:NSDictionary.class]) return -1;
    id number = prefs[bundleIdentifier];
    if (![number isKindOfClass:NSNumber.class]) return -1;
    return ((NSNumber *)number).integerValue != 0;
}

- (NSArray<NSDictionary *> *)pairs832 {
    id raw = [self valueForKey:kDSPrefPairs832 fallback:nil];
    if (![raw isKindOfClass:NSArray.class]) return @[];
    NSMutableArray *pairs = [NSMutableArray array];
    for (id element in raw) {
        if (![element isKindOfClass:NSDictionary.class]) continue;
        id top = element[@"top"];
        id bottom = element[@"bottom"];
        if (![top isKindOfClass:NSString.class] || ![bottom isKindOfClass:NSString.class]) continue;
        if (((NSString *)top).length == 0 || ((NSString *)bottom).length == 0) continue;
        [pairs addObject:@{ @"top": top, @"bottom": bottom }];
        if (pairs.count > 5) break;
    }
    return pairs;
}

- (void)setPairs832:(NSArray<NSDictionary *> *)pairs {
    if (![NSThread isMainThread]) return;
    if (![pairs isKindOfClass:NSArray.class]) return;
    id value = pairs.count < 7 ? [pairs copy] : [pairs subarrayWithRange:NSMakeRange(0, 6)];
    CFPreferencesSetAppValue((CFStringRef)kDSPrefPairs832,
                             (__bridge CFTypeRef)value,
                             (CFStringRef)kDSPreferenceDomain);
    CFPreferencesAppSynchronize((CFStringRef)kDSPreferenceDomain);
    [self reload];
    dispatch_sync(_queue, ^{
        notify_post(kDSPreferencesChangedNotification);
    });
}

- (NSInteger)floatSize833 {
    id value = [self valueForKey:kDSPrefFloatSize833 fallback:@1];
    if ([value isKindOfClass:NSNumber.class]) {
        NSInteger size = ((NSNumber *)value).integerValue;
        if (size > 2) size = 1;
        return size;
    }
    return 1;
}

- (void)setFloatSize833:(NSInteger)size {
    if (![NSThread isMainThread]) return;
    if (size > 2) size = 1;
    CFPreferencesSetAppValue((CFStringRef)kDSPrefFloatSize833,
                             (__bridge CFTypeRef)@(size),
                             (CFStringRef)kDSPreferenceDomain);
    CFPreferencesAppSynchronize((CFStringRef)kDSPreferenceDomain);
    [self reload];
    dispatch_sync(_queue, ^{
        notify_post(kDSPreferencesChangedNotification);
    });
}

- (void)clearRecents825 {
    if (![NSThread isMainThread]) return;
    NSMutableDictionary *state = [([NSDictionary dictionaryWithContentsOfFile:kDSSharedStatePath] ?: @{}) mutableCopy];
    state[@"recents"] = @[];
    [state writeToFile:kDSSharedStatePath atomically:YES];
    dispatch_sync(_queue, ^{
        notify_post(kDSPreferencesChangedNotification);
    });
}

- (NSInteger)recentsLimit825 {
    NSInteger limit = [[self valueForKey:kDSPrefRecentsLimit825 fallback:@12] integerValue];
    if (limit > 29) limit = 30;
    if (limit < 5) limit = 4;
    return limit;
}

- (BOOL)hideCopyLogs825 {
    return [[self valueForKey:kDSPrefHideCopyLogs825 fallback:@NO] boolValue];
}

- (void)writeStatus825:(NSDictionary *)status {
    if (![NSThread isMainThread]) return;
    if (status.count == 0) return;
    if ([gDSStatus825 isEqualToDictionary:status]) return;
    gDSStatus825 = [status copy];
    for (id key in status) {
        CFPreferencesSetAppValue((CFStringRef)key,
                                 (__bridge CFTypeRef)status[key],
                                 (CFStringRef)kDSPreferenceDomain);
    }
    CFPreferencesAppSynchronize((CFStringRef)kDSPreferenceDomain);
}

@end
