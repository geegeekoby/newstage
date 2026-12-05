#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSQuickPanGestureRecognizer : UIPanGestureRecognizer
{
  id _start;
  BOOL _haveStart;
}
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2;
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2;
@end
