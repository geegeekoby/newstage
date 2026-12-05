#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSArray, UIColor;

@interface DSWaveformView : UIView
{
  NSArray * _bars;
  BOOL _animating;
  UIColor * _barColor;
}
- (id)initWithFrame:(CGRect)frame;
- (void)setBarColor:(UIColor *)color;
- (void)layoutSubviews;
- (void)layoutBars;
- (void)setAnimating:(BOOL)animating;
- (BOOL)animating;
- (UIColor *)barColor;
@end
