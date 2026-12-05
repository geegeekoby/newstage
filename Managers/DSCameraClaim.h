#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSString;

@interface DSCameraClaim : NSObject
{
  BOOL _presence;
  BOOL _presenceLogged;
  NSString * _bundle;
  double _lastHeard;
  id _assertion;
  NSInteger _lastReason;
  double _lastResend;
  NSString * _hostBundle;
  NSString * _hostPath;
  double _lastMove;
  id _frame;
}
- (id)bundle;
- (void)setBundle:(id)arg1;
- (id)lastHeard;
- (void)setLastHeard:(id)arg1;
- (id)assertion;
- (void)setAssertion:(id)arg1;
- (id)frame;
- (void)setFrame:(id)arg1;
- (id)lastReason;
- (void)setLastReason:(id)arg1;
- (id)lastResend;
- (void)setLastResend:(id)arg1;
- (BOOL)presence;
- (void)setPresence:(id)arg1;
- (id)hostBundle;
- (void)setHostBundle:(id)arg1;
- (id)hostPath;
- (void)setHostPath:(id)arg1;
- (BOOL)presenceLogged;
- (void)setPresenceLogged:(id)arg1;
- (id)lastMove;
- (void)setLastMove:(id)arg1;
@end
