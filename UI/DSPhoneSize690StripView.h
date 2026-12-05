#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface DSPhoneSize690StripView : UIView
@property (nonatomic) NSInteger touchMode;
@property (nonatomic, copy) NSString *bundle;
@property (nonatomic) double stripTop;
@property (nonatomic) double fit;
@property (nonatomic, copy) void (^itemTapHandler)(NSInteger tag, NSString *bundleIdentifier);
@property (nonatomic, copy) void (^itemHoldHandler)(NSInteger tag, NSString *bundleIdentifier);
@property (nonatomic) BOOL darkMode;
@property (nonatomic, strong) NSMutableArray<UIControl *> *items;
@end