#import "DSStatusBarPeekTarget.h"
#import "DSStageManager.h"

@implementation DSStatusBarPeekTarget

- (void)tapped:(UIGestureRecognizer *)sender {
    if (sender.state == UIGestureRecognizerStateEnded) {
        id manager = [DSStageManager sharedManager];
        (void)manager;
    }
}

@end