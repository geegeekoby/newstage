#import <UIKit/UIKit.h>

// 918 section-index rail (840): a vertical stack of letter labels the user can
// scrub with a drag or VoiceOver increment/decrement. Emits
// UIControlEventValueChanged when the picked index changes.
@interface DSLetterIndex840 : UIControl

@property (nonatomic, strong) NSArray *letters;        // _letters
@property (nonatomic, assign) NSUInteger pick840;      // _pick840
@property (nonatomic, strong) UIColor *textColor840;   // _textColor840

@end