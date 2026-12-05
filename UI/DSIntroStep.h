#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@class NSString;

@interface DSIntroStep : NSObject
{
  NSString * _title;
  NSString * _body;
  NSInteger _demo;
}
- (id)title;
- (void)setTitle:(id)arg1;
- (id)body;
- (void)setBody:(id)arg1;
- (id)demo;
- (void)setDemo:(id)arg1;
- (id)stepWithTitle:(id)arg1 body:(id)arg2 demo:(id)arg3;
@end
