#import <UIKit/UIKit.h>
#import "DSAppLibrary.h"

@class DSAppPickerViewController;

@protocol DSAppPickerDelegate <NSObject>
// `view` is the tapped plate, used as the source geometry for the launch zoom.
- (void)appPicker:(DSAppPickerViewController *)picker didSelectEntry:(DSAppEntry *)entry fromView:(UIView *)view;
// Held down long enough for the fill to complete: hand the app the whole screen.
- (void)appPicker:(DSAppPickerViewController *)picker didHoldEntry:(DSAppEntry *)entry fromView:(UIView *)view;
@optional
- (void)appPickerNeedsKeyWindowForSearch:(DSAppPickerViewController *)picker;
- (void)appPickerDidEndSearch:(DSAppPickerViewController *)picker;
- (BOOL)appPickerShouldWaitBeforeSearchEditing:(DSAppPickerViewController *)picker;
@optional
- (void)appPickerWantsQuickSettings851:(DSAppPickerViewController *)picker;
- (void)appPickerWantsHistory866:(DSAppPickerViewController *)picker;
- (NSInteger)appPickerHistoryCount866:(DSAppPickerViewController *)picker;
@end

// What the stage shows when no app is loaded: a search field, a two column
// "Recently Opened" grid (with pinned apps first) and the full app library
// underneath, all in one scroll view clipped by the card.
@interface DSAppPickerViewController : UIViewController

@property (nonatomic, weak) id<DSAppPickerDelegate> delegate;
@property (nonatomic, assign) BOOL darkMode;
// Apps already on a stage, including ones minimized into a corner.
@property (nonatomic, copy) NSSet<NSString *> *unavailableBundleIdentifiers;

// 4.5.918 style824 edge-pill.
@property (nonatomic, assign) BOOL style824;
@property (nonatomic, strong) DSAppEntry *cardEntry824;

- (void)reloadContent;
- (void)resetScrollPosition;
- (void)dismissKeyboard;
- (void)reassertSearchEditing;
- (void)restartSearchEditing;
// 4.5.720: the search field is the first responder.
- (BOOL)searchFieldIsEditing;
- (NSString *)searchEditingDebugSummary;

// 918 edge-pill.
- (void)s824Update;
- (void)s824ApplyColors;
- (void)s824LayoutGlass;
- (void)s824ScaleCarousel;
- (void)s824SegTapped:(UIButton *)button;
- (void)s824Entrance;
- (BOOL)s840Wanted;
- (void)s840Layout;
- (void)s840Changed:(NSInteger)index;
- (void)style828Refresh;
- (NSArray<DSAppEntry *> *)s825Pins;
- (void)s825SavePins:(NSArray<NSString *> *)pins why:(NSString *)reason;
- (NSString *)cardName824;
- (void)setCardName824:(NSString *)name;
- (void)s866Tapped;
- (void)s866LayoutNextToGear:(double)offset;
- (void)s851Tapped;


@end
