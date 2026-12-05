#import <UIKit/UIKit.h>
#import "DSAppLibrary.h"

@interface DSAppCellContentView : UIControl

@property (nonatomic, assign) BOOL chipStyle;
@property (nonatomic, assign) BOOL style823;
@property (nonatomic, assign, getter=style824) BOOL style824;
@property (nonatomic, strong) DSAppEntry *entry;
@property (nonatomic, assign) BOOL darkMode;
@property (nonatomic, assign) BOOL showsNowPlaying;
@property (nonatomic, assign) BOOL unavailable;
@property (nonatomic, strong) UIColor *accent824;
@property (nonatomic, assign) CGFloat holdProgress;
@property (nonatomic, assign) double baseScale824;
@property (nonatomic, copy) NSString *badge842;

- (void)setHoldProgress:(CGFloat)holdProgress animated:(BOOL)animated duration:(NSTimeInterval)duration;
- (void)setStyle824:(BOOL)style824;
- (BOOL)style824;
- (void)setStyle823:(BOOL)style823;
- (BOOL)style823;
- (void)setAccent824:(UIColor *)accent824;
- (UIColor *)accent824;
- (void)setBaseScale824:(double)baseScale824;
- (double)baseScale824;
- (void)a11y843Apply;
- (void)setBadge842:(NSString *)badge;
- (NSString *)badge842;
- (void)layoutBadge842;
- (void)layoutCell842;
- (void)setDarkMode:(BOOL)darkMode;
- (void)setStyle823:(BOOL)style823;
- (void)setChipStyle:(BOOL)chipStyle;
- (void)setEntry:(DSAppEntry *)entry;
- (void)setShowsNowPlaying:(BOOL)showsNowPlaying;
- (void)setUnavailable:(BOOL)unavailable;
- (void)setDarkMode:(BOOL)darkMode;
- (void)setHighlighted:(BOOL)highlighted;
- (void)setHoldProgress:(CGFloat)holdProgress animated:(BOOL)animated duration:(NSTimeInterval)duration;

@end
