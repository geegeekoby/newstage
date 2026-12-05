#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSPS678TouchObserver : UIGestureRecognizer
{
  id _start;
  BOOL _tracking;
  id _downHandler;
  id _endHandler;
}
- (id)init;
- (BOOL)canPreventGestureRecognizer:(id)arg1;
- (BOOL)canBePreventedByGestureRecognizer:(id)arg1;
- (BOOL)shouldRequireFailureOfGestureRecognizer:(id)arg1;
- (BOOL)shouldBeRequiredToFailByGestureRecognizer:(id)arg1;
- (void)ps678Finish:(id)arg1 cancelled:(id)arg2;
- (void)touchesBegan:(id)arg1 withEvent:(id)arg2;
- (void)touchesMoved:(id)arg1 withEvent:(id)arg2;
- (void)touchesEnded:(id)arg1 withEvent:(id)arg2;
- (void)touchesCancelled:(id)arg1 withEvent:(id)arg2;
- (void)reset;
- (id)downHandler;
- (void)setDownHandler:(id)arg1;
- (id)endHandler;
- (void)setEndHandler:(id)arg1;
@end
