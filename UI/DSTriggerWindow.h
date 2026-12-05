#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class DSGestureController;

@interface DSTriggerWindow : UIWindow
@property (nonatomic, copy) BOOL (^touchTest)(CGPoint point);
@end