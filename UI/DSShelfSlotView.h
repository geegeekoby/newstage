#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSString, UIImageView, UILabel, UILongPressGestureRecognizer;

@interface DSShelfSlotView : UIControl
{
  UIImageView * _iconView;
  UIImageView * _plusView;
  UILabel * _caption;
  UILongPressGestureRecognizer * _hold;
  NSString * _bundleIdentifier;
  NSInteger _half;
  id _holdHandler;
}
- (id)initWithFrame:(CGRect)arg1;
- (void)held:(id)arg1;
- (void)showBundleIdentifier:(NSString *)arg1 dark:(BOOL)arg2 title:(NSString *)arg3;
- (void)layoutSubviews;
- (void)setHighlighted:(BOOL)arg1;
- (NSInteger)half;
- (void)setHalf:(NSInteger)arg1;
- (id)holdHandler;
- (void)setHoldHandler:(id)arg1;
@end