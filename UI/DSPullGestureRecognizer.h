#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSPullGestureRecognizer : UIPanGestureRecognizer
- (BOOL)_delaysTouchesForSystemGestures;
@end
