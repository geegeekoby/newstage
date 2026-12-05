#import <UIKit/UIKit.h>

// 918 status-bar peek (749/770 family) gesture target. When the gesture ends
// (state == 3) it drives the shared stage manager to reveal the peek.
@interface DSStatusBarPeekTarget : NSObject
- (void)tapped:(UIGestureRecognizer *)sender;
@end