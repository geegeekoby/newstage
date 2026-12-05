#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSStageRootViewController : UIViewController
- (BOOL)prefersStatusBarHidden;
- (id)supportedInterfaceOrientations;
- (BOOL)shouldAutorotate;
- (void)traitCollectionDidChange:(id)arg1;
@end
