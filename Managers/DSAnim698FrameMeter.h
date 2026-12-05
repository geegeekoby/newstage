#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class CADisplayLink, NSString;

@interface DSAnim698FrameMeter : NSObject
{
  CADisplayLink * _link;
  double _startedAt;
  double _last;
  NSUInteger _frames;
  NSUInteger _slow;
  double _maxGap;
  NSString * _name;
}
- (void)start;
- (void)tick:(id)arg1;
- (void)stop;
- (id)name;
- (void)setName:(id)arg1;
@end
