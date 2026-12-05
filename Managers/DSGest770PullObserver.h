#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSGest770PullObserver : NSObject
{
  BOOL _adopted;
  double _began;
}
- (void)pullChanged:(id)arg1;
- (BOOL)adopted;
- (void)setAdopted:(id)arg1;
- (id)began;
- (void)setBegan:(id)arg1;
@end
