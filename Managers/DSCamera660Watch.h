#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSString;

@interface DSCamera660Watch : NSObject
{
  id _slots;
  unsigned short _lastSeq;
  unsigned int _bundleHash;
  int _doorbell;
  unsigned int _pid;
  NSString * _bundle;
}
- (id)bundle;
- (void)setBundle:(id)arg1;
- (id)bundleHash;
- (void)setBundleHash:(id)arg1;
- (id)doorbell;
- (void)setDoorbell:(id)arg1;
- (id)pid;
- (void)setPid:(id)arg1;
- (id)lastSeq;
- (void)setLastSeq:(id)arg1;
@end
