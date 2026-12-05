#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import <objc/message.h>
#import <substrate.h>
#import "DSBootstrap.h"
#import "DSHomeReady.h"
#import "DSStageDebug.h"
#import "DSStageManager.h"
#import "DSSceneHost.h"
#import "DSInCallStage.h"

// Dynamic Stage 4.5.918 - clean reconstruction.
//
// Constructor ported from the working 5bbd9192 dylib:
//   __mod_init_func -> SpringBoard applicationDidFinishLaunching:
//   hook -> stage activate; and the stayed-up block which clears the boot
//   guard, sets DSStayedUp823, and calls pilllook827StayedUp so the shelf
//   installs the 918 edge pill (style823 / look827). The occl798 / latch754 /
//   crash-log / beat756 crash-trap scaffolding from the original is
//   intentionally omitted.
//
// 918 clean source: the old 854 modern-tab look is removed (s854On -> NO in
// DSStageShelfView / DSStageDebug), so the edge pill is the only look.
//
// Lifecycle hooks (ported from the Stage_ group of hooks_manifest.txt):
//   frontDisplayDidChange / FBScene updateSettings / FBSceneManager
//   destroyScene / SBApplication processDidExit / SBAppViewController
//   sceneHandle:didUpdateSettings / SBHomeGrabberView frame+layout+alpha+
//   didMoveToWindow / SBApplicationInfo isMedusaCapable. Each is a thin
//   MSHookMessageEx wrapper that calls the same exported DSStage* helpers the
//   decompiled FUN_ bodies call, then chains to the original IMP.

@interface DSStageManager (DS918Ctor)
- (void)pilllook827StayedUp;
@end

static void (*DSDynamicStage918OrigDidFinishLaunching)(id, SEL, id) = NULL;
static dispatch_once_t DSDynamicStage918Once;

static void DSDynamicStage918StayedUp(void) {
    if (DSKillSwitchPresent()) return;
    DSBootstrapMarkLaunchSucceeded();
    DSStayedUp823 = YES;
    [[DSStageManager sharedManager] pilllook827StayedUp];
}

static void DSDynamicStage918ActivateOnce(void) {
    dispatch_once(&DSDynamicStage918Once, ^{
        DSWhenHomeScreenIsReady(^{
            [[DSStageManager sharedManager] activate];
            // Stayed-up: after SpringBoard has been up ~8s, clear
            // the boot guard and let the shelf install the 918 edge pill.
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(8.0 * NSEC_PER_SEC)),
                           dispatch_get_main_queue(), ^{
                DSDynamicStage918StayedUp();
            });
        });
    });
}

static void DSDynamicStage918DidFinishLaunching(id self, SEL _cmd, id notification) {
    if (DSDynamicStage918OrigDidFinishLaunching) {
        DSDynamicStage918OrigDidFinishLaunching(self, _cmd, notification);
    }
    DSDynamicStage918ActivateOnce();
}

// ---- Stage_ lifecycle hooks (ported from hooks_manifest.txt) -----------------
// (option-2 baseline: lifecycle hooks not yet wired; ctor + stayed-up only)

__attribute__((constructor))
static void DSDynamicStage918Init(void) {
    @autoreleasepool {
        if (DSKillSwitchPresent()) return;

        if (DSLaunchGuardTripped()) {
            // Safe mode: the Boot group still loads, but Stage must not install.
            DSBootstrapMarkLaunchSucceeded();
            return;
        }

        if (!DSBootstrapBeginFullInstall()) return;

        Class springBoard = objc_getClass("SpringBoard");
        if (springBoard) {
            MSHookMessageEx(springBoard,
                            @selector(applicationDidFinishLaunching:),
                            (IMP)DSDynamicStage918DidFinishLaunching,
                            (IMP *)&DSDynamicStage918OrigDidFinishLaunching);
        }

        // Fallback: if the hook never fires (SpringBoard already launched), or as
        // the delayed half of the original constructor's dispatch_after blocks,
        // activate once the home screen settles.
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(6.0 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            DSDynamicStage918ActivateOnce();
        });
    }
}