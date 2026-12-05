#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class UIImageView, UIView;

@interface DSLaunchPlaceholderView : UIView
{
  UIView * _storyboardView;
  UIImageView * _iconView;
}
- (id)initWithBundleIdentifier:(id)arg1 icon:(id)arg2 dark:(id)arg3;
- (id)launchViewForBundleIdentifier:(id)arg1;
- (void)layoutSubviews;
@end
