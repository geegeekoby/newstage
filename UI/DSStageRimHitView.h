#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSArray;

@interface DSStageRimHitView : UIView
{
  double _hitBand;
  double _frameBand;
  NSArray * _catchers;
  id _rejectsWindowPoint;
  id _catcherAvoid;
}
- (id)initWithFrame:(id)arg1;
- (void)layoutSubviews;
- (void)layoutRimCatchers;
- (BOOL)pointInside:(id)arg1 withEvent:(id)arg2;
- (id)hitBand;
- (void)setHitBand:(id)arg1;
- (id)frameBand;
- (void)setFrameBand:(id)arg1;
- (id)catchers;
- (void)setCatchers:(id)arg1;
- (id)catcherAvoid;
- (void)setCatcherAvoid:(id)arg1;
- (id)rejectsWindowPoint;
- (void)setRejectsWindowPoint:(id)arg1;
@end
