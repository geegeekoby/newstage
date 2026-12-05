#import "DSSafe749Target.h"

@implementation DSSafe749Target

- (void)tap {
    UIWindow *window = UIApplication.sharedApplication.keyWindow;
    UIView *host = window.rootViewController.view;
    UIView *target = [host viewWithTag:749];
    if (target) target.hidden = !target.hidden;
}

@end