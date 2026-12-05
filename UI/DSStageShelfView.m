#import "DSStageShelfView.h"
#import "DSAppLibrary.h"
#import "DSStageDebug.h"
#import "DSPreferences.h"
#import "DSPhoneSize690StripView.h"

// Methods implemented in the (EdgePill918) category below; declared here so the
// main @implementation can call them (a category is not visible to the main
// implementation without a declaration).
@interface DSStageShelfView (EdgePill918)
- (void)s826ApplyColors;
- (void)s826Show:(BOOL)show animated:(BOOL)animated;
- (void)s826Build;
- (void)s826ItemDown:(id)item;
- (void)s826ItemUp:(id)item;
- (void)s826ItemTapped:(id)item;
- (void)s826ItemHeld:(id)item;
- (id)s826Wrap:(id)view badge:(id)badge;
- (id)s826ItemWithIcon:(UIImage *)icon symbol:(NSString *)symbol tag:(NSInteger)tag dimmed:(BOOL)dimmed caption:(NSString *)caption;
- (id)s832PairForTag:(NSInteger)tag;
- (id)s832PairItem:(NSDictionary *)pair tag:(NSInteger)tag;
- (void)s832SavePair;
- (void)s832PairHeld:(UILongPressGestureRecognizer *)g;
- (void)s827ApplyColors;
- (void)s827Layout;
- (void)s827Install;
- (void)s827Remove;
- (void)s827Hint;
- (void)s827PlusPanned:(UIPanGestureRecognizer *)g;
- (void)s854Colors;
- (void)s854Layout;
- (void)s854Install;
- (void)s854Hint;
- (void)s857Install;
- (void)s857Swiped:(UISwipeGestureRecognizer *)g;
- (BOOL)s854On;
- (void)refresh827;
- (void)install837;
- (void)s837Held:(UILongPressGestureRecognizer *)g;
- (void)s838Swiped:(UISwipeGestureRecognizer *)g;
- (void)s848Note:(NSString *)note;
- (BOOL)s848StripGone;
- (void)a11y843Notch;
@end

static const CGFloat kDSWhitePillWidth = 44.0;
static const CGFloat kDSWhitePillHeight = 30.0;
static const CGFloat kDSWhitePillCornerRadius = 15.0;
static const CGFloat kDS690ItemHeight = 54.0;
static const CGFloat kDS690StripCornerRadius = 15.0;
static const CGFloat kDS690StripWidth = 60.0;

@implementation DSStageShelfView {
    DSPhoneSize690StripView *_stripView;
    UIView *_whitePill;
    BOOL _open;
    BOOL _darkMode;
    BOOL _draggingSlot;
    CGPoint _slotHomeCenter;
    // 918 edge-pill handlers.
    id _cardMenuHandler863;
    id _closeAllHandler844;
    id _floatHoldHandler833;
    id _pairOpenHandler832;
    id _togglesHandler846;
    // 918 strip / tab / cap state (literal 5bbd9192 architecture).
    NSString *_top826;
    NSString *_bottom826;
    NSString *_float826;
    NSString *_topBundle;
    BOOL _open826;
    BOOL _parkedTop826;
    BOOL _parkedBottom826;
    UILongPressGestureRecognizer *_hold837;
    UISwipeGestureRecognizer *_swipeUp857;
    UISwipeGestureRecognizer *_swipeDown857;
    UIView *_tab854;
    CAGradientLayer *_tabSheen854;
    CAShapeLayer *_tabSheenMask854;
    CAGradientLayer *_tabEdge854;
    CAShapeLayer *_tabEdgeMask854;
    UIView *_cap827;
    CAGradientLayer *_capBorder827;
    CAShapeLayer *_capBorderMask827;
    CAGradientLayer *_capSheen827;
    CAShapeLayer *_capSheenMask827;
    BOOL _look827;
    BOOL _hinted827;
    CGPoint _dragHome827;
    NSMutableArray *_recents839;
    id _recentOpenHandler839;
    id _cardTapHandler;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        self.backgroundColor = UIColor.clearColor;
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;

        // White pill view (replaces notch/chevron)
        _whitePill = [[UIView alloc] initWithFrame:CGRectZero];
        _whitePill.layer.cornerRadius = kDSWhitePillCornerRadius;
        _whitePill.layer.cornerCurve = kCACornerCurveContinuous;
        _whitePill.clipsToBounds = YES;
        _whitePill.userInteractionEnabled = YES;
        _whitePill.accessibilityLabel = @"Stages";
        [self addSubview:_whitePill];

        // Tap gesture on white pill
        UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(whitePillTapped)];
        tap.cancelsTouchesInView = NO;
        [_whitePill addGestureRecognizer:tap];

        // Long press for new stage
        _hold837 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(whitePillHeld:)];
        _hold837.minimumPressDuration = 0.5;
        _hold837.allowableMovement = 12.0;
        _hold837.cancelsTouchesInView = NO;
        [_whitePill addGestureRecognizer:_hold837];

        // Initialize strip view
        _stripView = [[DSPhoneSize690StripView alloc] initWithFrame:CGRectZero];
        _stripView.hidden = YES;
        _stripView.alpha = 0.0;
        __weak __typeof(self) weakSelf = self;
        _stripView.itemTapHandler = ^(NSInteger tag, NSString *bundleIdentifier) {
            __strong __typeof(weakSelf) strongSelf = weakSelf;
            if (strongSelf) {
                // Find the item by tag and call s826ItemTapped:
                for (UIControl *item in strongSelf->_stripView.items) {
                    if (item.tag == tag) {
                        [strongSelf s826ItemTapped:item];
                        break;
                    }
                }
            }
        };
        _stripView.itemHoldHandler = ^(NSInteger tag, NSString *bundleIdentifier) {
            __strong __typeof(weakSelf) strongSelf = weakSelf;
            if (strongSelf) {
                // Find the item by tag and call s826ItemHeld:
                for (UIControl *item in strongSelf->_stripView.items) {
                    if (item.tag == tag) {
                        [strongSelf s826ItemHeld:item];
                        break;
                    }
                }
            }
        };
        [self addSubview:_stripView];

        self.darkMode = YES;
    }
    return self;
}

- (void)setDarkMode:(BOOL)darkMode {
    _darkMode = darkMode;
    _whitePill.backgroundColor = darkMode ? [UIColor colorWithWhite:1.0 alpha:0.9] : [UIColor colorWithWhite:0.0 alpha:0.7];
    _stripView.darkMode = darkMode;
    [self s826ApplyColors];
    [self s827ApplyColors];
    [self s854Colors];
}

- (BOOL)open {
    return _open;
}

- (void)reloadTopBundleIdentifier:(NSString *)top bottomBundleIdentifier:(NSString *)bottom {
    // Legacy method - unused with new pill UI
}

- (void)reload826Top:(NSString *)top bottom:(NSString *)bottom float:(NSString *)floatId parkedTop:(BOOL)parkedTop parkedBottom:(BOOL)parkedBottom {
    _top826 = [top copy];
    _bottom826 = [bottom copy];
    _float826 = [floatId copy];
    _parkedTop826 = parkedTop;
    _parkedBottom826 = parkedBottom;
    [self s826Build];
}

- (DSPhoneSize690StripView *)stripView {
    return _stripView;
}

- (CGRect)whitePillFrame {
    CGFloat height = CGRectGetHeight(self.bounds);
    CGFloat width = CGRectGetWidth(self.bounds);
    return CGRectMake(width - kDSWhitePillWidth - 4.0,
                      floor((height - kDSWhitePillHeight) / 2.0),
                      kDSWhitePillWidth,
                      kDSWhitePillHeight);
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _whitePill.frame = [self whitePillFrame];
    _whitePill.layer.cornerRadius = kDSWhitePillCornerRadius;

    if (_open826 && _stripView) {
        CGRect pillFrame = [self whitePillFrame];
        CGFloat height = _stripView.items.count * kDS690ItemHeight + 10.0;
        _stripView.frame = CGRectMake(CGRectGetMinX(pillFrame) - 8.0 - 60.0,
                                      CGRectGetMidY(pillFrame) - height * 0.5,
                                      60.0, height);
        _stripView.layer.cornerRadius = kDS690StripCornerRadius;
    }

    if (_look827) {
        [self s827Layout];
    }
    [self s854Layout];
}

- (void)whitePillTapped {
    [self setOpen:!_open animated:YES];
}

- (void)whitePillHeld:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    if (DS848On("pill848")) {
        if ([self s848StripGone]) {
            [_stripView removeFromSuperview];
            _stripView = nil;
            _open826 = NO;
            _open = NO;
            [self applyChevron];
        }
        [self s848Note:_open ? @"hold ignored: the strip is open" : @"hold: New Stage"];
    }
    if (!_open && !_draggingSlot && DS837On("hold837")) {
        _DSUserAction828 = 1;
        if (self.halfHandler) {
            if (!DS846On("toggles846") || DS834On("haptic834")) {
                UIImpactFeedbackGenerator *gen = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
                [gen impactOccurred];
            }
            self.halfHandler(1);
        }
    }
}

- (void)setOpen:(BOOL)open animated:(BOOL)animated {
    if (_open == open) return;

    if (!open) {
        if (_open826) {
            _open = NO;
            _open826 = NO;
            [self applyChevron];
            [self s826Show:NO animated:animated];
            return;
        }
    } else {
        if (self.willOpenHandler) self.willOpenHandler();
        if (DSStayedUp823 && [NSThread isMainThread] && DSFeature699On("pill826")) {
            _open = YES;
            _open826 = YES;
            [self applyChevron];
            [self s826Show:YES animated:animated];
            if (_open826) return;
        }
    }

    if (open && self.willOpenHandler) self.willOpenHandler();
    _open = open;
    [self applyChevron];
    [self setNeedsLayout];
    [self layoutIfNeeded];

    void (^changes)(void) = ^{
        // No panel animation needed - strip handles its own
    };
    if (animated) {
        [UIView animateWithDuration:0.28
                              delay:0
                            options:UIViewAnimationOptionCurveEaseInOut
                         animations:changes
                         completion:nil];
    } else {
        changes();
    }
}

- (void)applyChevron {
    // No chevron - white pill stays as is
}

- (CGRect)whitePillHitFrame {
    CGRect pill = [self whitePillFrame];
    pill.origin.x -= 8.0;
    pill.size.width += 8.0;
    pill.origin.y -= 12.0;
    pill.size.height += 24.0;
    return pill;
}

- (BOOL)claimsPoint:(CGPoint)point {
    if (_draggingSlot) return YES;
    if (CGRectContainsPoint([self whitePillHitFrame], point)) return YES;
    if (_open826 && _stripView && CGRectContainsPoint(_stripView.frame, point)) return YES;
    return NO;
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    if (!self.userInteractionEnabled || self.hidden || self.alpha < 0.01) return nil;
    if (![self pointInside:point withEvent:event]) return nil;

    if (_open826 && _stripView && !_stripView.hidden) {
        CGPoint inStrip = [self convertPoint:point toView:_stripView];
        if ([_stripView pointInside:inStrip withEvent:event]) {
            return [_stripView hitTest:inStrip withEvent:event];
        }
    }

    if (CGRectContainsPoint([self whitePillHitFrame], point)) {
        return _whitePill;
    }

    return [super hitTest:point withEvent:event];
}

@end

#pragma mark - 918 edge-pill (literal 5bbd9192 bodies)

@implementation DSStageShelfView (EdgePill918)

#pragma mark 826 strip

#pragma mark - s826 Shelf Strip

- (void)s826Build {
    NSMutableArray *items = [NSMutableArray array];
    NSString *top = _top826;
    NSString *bottom = _bottom826;

    if (top.length > 0 && bottom.length > 0) {
        BOOL paired = NO;
        if (DS832On("pair832")) {
            NSArray *pairs = [DSPreferences sharedPreferences].pairs832;
            for (NSDictionary *pair in pairs) {
                if ([[pair objectForKey:@"top"] isEqual:top] &&
                    [[pair objectForKey:@"bottom"] isEqual:bottom]) { paired = YES; break; }
            }
            if (!paired) {
                [items addObject:[self s826Wrap:[self s826ItemWithIcon:nil symbol:@"plus.square.on.square" tag:4 dimmed:NO caption:@"Save Pair"] badge:nil]];
            }
            NSUInteger pairIndex = 0;
            for (NSDictionary *pair in [DSPreferences sharedPreferences].pairs832) {
                if (pairIndex >= 5) break;
                [items addObject:[self s826Wrap:[self s832PairItem:pair tag:(NSInteger)(100 + pairIndex)] badge:nil]];
                pairIndex++;
            }
        }
    }

    [_recents839 removeAllObjects];
    BOOL showRecents = (top.length > 0 || bottom.length > 0 || _topBundle.length > 0) &&
                       _recentOpenHandler839 != nil && DS839On("recent839");
    if (showRecents) {
        if (!_recents839) _recents839 = [NSMutableArray array];
        NSArray *recents = [[DSAppLibrary sharedLibrary] recentApplicationsLimitedTo:3];
        for (DSAppEntry *proxy in recents) {
            if (proxy.bundleIdentifier.length == 0) continue;
            UIImage *icon = [[DSAppLibrary sharedLibrary] iconForBundleIdentifier:proxy.bundleIdentifier];
            NSString *caption = [NSString stringWithFormat:@"Open %@", proxy.displayName ?: proxy.bundleIdentifier];
            UIControl *item = [self s826ItemWithIcon:icon symbol:nil tag:(NSInteger)(200 + _recents839.count) dimmed:NO caption:caption];
            item = [self s826Wrap:item badge:nil];
            if (DS856On("audio856")) [self s856Decorate:item bundle:proxy.bundleIdentifier audio:nil];
            [items addObject:item];
            [_recents839 addObject:proxy.bundleIdentifier];
        }
    }

    if (top.length > 0 && bottom.length > 0 && !_parkedTop826 && !_parkedBottom826 && DS830On("swap830")) {
        [items addObject:[self s826Wrap:[self s826ItemWithIcon:nil symbol:@"arrow.up.arrow.down" tag:3 dimmed:NO caption:@"Swap"] badge:nil]];
    }
    if ((top.length > 0 || bottom.length > 0 || _topBundle.length > 0) && _closeAllHandler844 && DS844On("closeall844")) {
        [items addObject:[self s826Wrap:[self s826ItemWithIcon:nil symbol:@"xmark.circle" tag:5 dimmed:NO caption:@"Close All"] badge:nil]];
    }
    if (_togglesHandler846 && DS846On("toggles846") && !DS851On("gear851")) {
        [items addObject:[self s826Wrap:[self s826ItemWithIcon:nil symbol:@"gearshape" tag:6 dimmed:NO caption:@"Toggles"] badge:nil]];
    }

    _stripView.items = items;
    [self s826ApplyColors];
    if (DS838On("swipe838")) {
        UISwipeGestureRecognizer *swipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(s838Swiped:)];
        swipe.direction = UISwipeGestureRecognizerDirectionLeft;
        [_stripView addGestureRecognizer:swipe];
    }
    [self setNeedsLayout];
    [self layoutIfNeeded];
}

- (void)s826ApplyColors {
    if (!_stripView) return;
    UIColor *white = [UIColor colorWithWhite:1.0 alpha:_darkMode ? 0.10 : 0.22];
    _stripView.backgroundColor = _darkMode ? [UIColor colorWithWhite:0.10 alpha:0.92] : [UIColor colorWithWhite:0.92 alpha:0.94];
    _stripView.layer.borderColor = white.CGColor;
    _stripView.layer.borderWidth = 0.0;
}

- (void)s826Show:(BOOL)show animated:(BOOL)animated {
    if (!show) {
        if (_stripView) {
            _stripView.hidden = YES;
            _stripView.alpha = 0.0;
            [UIView animateWithDuration:0.22 animations:^{
                _stripView.transform = CGAffineTransformMakeScale(0.2, 0.2);
            }];
        }
        return;
    }
    [self s826Build];
    _stripView.hidden = NO;
    _stripView.alpha = 0.0;
    _stripView.transform = CGAffineTransformMakeScale(0.2, 0.2);
    [UIView animateWithDuration:0.22 delay:0 options:UIViewAnimationOptionCurveEaseOut animations:^{
        self->_stripView.alpha = 1.0;
        self->_stripView.transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)s826ItemDown:(id)item {
    if (UIAccessibilityIsReduceMotionEnabled()) return;
    [UIView animateWithDuration:0.12 animations:^{
        ((UIControl *)item).transform = CGAffineTransformMakeScale(0.92, 0.92);
    }];
}

- (void)s826ItemUp:(id)item {
    [UIView animateWithDuration:0.28 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:0 animations:^{
        ((UIControl *)item).transform = CGAffineTransformIdentity;
    } completion:nil];
}

- (void)s826ItemTapped:(id)item {
    [self s826ItemUp:item];
    NSInteger tag = ((UIControl *)item).tag;
    [self setOpen:NO animated:YES];
    switch (tag) {
        case 4: [self s832SavePair]; return;
        case 5: if (_closeAllHandler844) ((void(^)(void))_closeAllHandler844)(); return;
        case 6: if (_togglesHandler846) ((void(^)(void))_togglesHandler846)(); return;
        case 9: if (self.halfHandler) self.halfHandler(1); return;
        default: break;
    }
    if (tag >= 200) {
        NSInteger index = tag - 200;
        if (index < (NSInteger)_recents839.count && _recentOpenHandler839) {
            ((void(^)(id))_recentOpenHandler839)(_recents839[index]);
        }
        return;
    }
    if (tag >= 100) {
        NSDictionary *pair = [self s832PairForTag:tag];
        if (pair && _pairOpenHandler832) {
            ((void(^)(id, id))_pairOpenHandler832)([pair objectForKey:@"top"], [pair objectForKey:@"bottom"]);
        }
        return;
    }
    if (_cardTapHandler) ((void(^)(NSInteger))_cardTapHandler)(tag);
}

- (void)s826ItemHeld:(UIControl *)item {
    NSInteger tag = item.tag;
    if (tag >= 2) return;
    NSString *bundle = tag == 1 ? _top826 : _bottom826;
    if (bundle.length == 0) return;
    [self s826ItemUp:item];
    if (_cardMenuHandler863 && DS863On("lock863")) {
        if (_cardMenuHandler863) ((void(^)(NSInteger))_cardMenuHandler863)(tag);
    } else {
        if (self.halfHoldHandler) self.halfHoldHandler(tag);
    }
    [self setOpen:NO animated:YES];
}

- (void)s854Install {
    if (_tab854 || !_whitePill || !DSStayedUp823 || ![NSThread isMainThread] || !DS854On("tab854")) return;
    [self s854Ensure];
}

- (id)s826Wrap:(id)view badge:(id)badge {
    (void)badge;
    return view;
}

- (id)s826ItemWithIcon:(UIImage *)icon symbol:(NSString *)symbol tag:(NSInteger)tag dimmed:(BOOL)dimmed caption:(NSString *)caption {
    UIControl *control = [[UIControl alloc] initWithFrame:CGRectMake(0, 0, kDS690StripWidth - 16.0, 44.0)];
    control.tag = tag;
    control.layer.cornerRadius = 12.0;
    control.layer.cornerCurve = kCACornerCurveContinuous;
    control.clipsToBounds = YES;
    control.accessibilityLabel = caption;
    UIImageView *iconView = [[UIImageView alloc] initWithImage:icon];
    iconView.contentMode = UIViewContentModeScaleAspectFill;
    iconView.clipsToBounds = YES;
    iconView.userInteractionEnabled = NO;
    iconView.frame = control.bounds;
    iconView.alpha = dimmed ? 0.4 : 1.0;
    [control addSubview:iconView];
    if (symbol.length > 0) {
        UIImageView *sym = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:symbol]];
        sym.contentMode = UIViewContentModeScaleAspectFit;
        sym.frame = CGRectInset(control.bounds, 10, 10);
        sym.tintColor = _darkMode ? UIColor.whiteColor : UIColor.blackColor;
        [control addSubview:sym];
    }
    [control addTarget:self action:@selector(s826ItemTapped:) forControlEvents:UIControlEventTouchUpInside];
    UILongPressGestureRecognizer *hold = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(s826ItemHeld:)];
    hold.minimumPressDuration = 0.5;
    [control addGestureRecognizer:hold];
    return control;
}

- (void)s856Decorate:(id)view bundle:(NSString *)bundle audio:(id)audio {
    (void)view; (void)bundle; (void)audio;
}

#pragma mark 832 pairs

#pragma mark - s832 App Pairs

- (id)s832PairForTag:(NSInteger)tag {
    NSArray *pairs = [DSPreferences sharedPreferences].pairs832;
    if (tag < 100 || (NSUInteger)(tag - 100) >= pairs.count) return nil;
    return pairs[tag - 100];
}

- (id)s832PairItem:(NSDictionary *)pair tag:(NSInteger)tag {
    UIImage *top = [[DSAppLibrary sharedLibrary] iconForBundleIdentifier:[pair objectForKey:@"top"]];
    UIImage *bottom = [[DSAppLibrary sharedLibrary] iconForBundleIdentifier:[pair objectForKey:@"bottom"]];
    UIControl *control = [self s826ItemWithIcon:nil symbol:nil tag:tag dimmed:NO caption:@"Open pair"];
    UIImageView *a = [[UIImageView alloc] initWithImage:top];
    UIImageView *b = [[UIImageView alloc] initWithImage:bottom];
    a.frame = CGRectMake(2, 2, 20, 20);
    b.frame = CGRectMake(22, 22, 20, 20);
    for (UIImageView *v in @[a, b]) {
        v.layer.cornerRadius = 6.0;
        v.layer.cornerCurve = kCACornerCurveContinuous;
        v.clipsToBounds = YES;
        v.userInteractionEnabled = NO;
        v.contentMode = UIViewContentModeScaleAspectFill;
        [control addSubview:v];
    }
    b.layer.borderWidth = 1.0;
    b.layer.borderColor = (_darkMode ? UIColor.blackColor : UIColor.whiteColor).CGColor;
    UILongPressGestureRecognizer *hold = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(s832PairHeld:)];
    hold.minimumPressDuration = 0.5;
    [control addGestureRecognizer:hold];
    return [self s826Wrap:control badge:nil];
}

- (void)s832SavePair {
    if (_top826.length == 0 || _bottom826.length == 0) return;
    NSMutableArray *pairs = [[DSPreferences sharedPreferences].pairs832 mutableCopy] ?: [NSMutableArray array];
    NSDictionary *pair = @{@"top": _top826, @"bottom": _bottom826};
    [pairs removeObject:pair];
    [pairs insertObject:pair atIndex:0];
    [DSPreferences sharedPreferences].pairs832 = pairs;
    if (!DS846On("toggles846") || DS834On("haptic834")) {
        UIImpactFeedbackGenerator *g = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
        [g impactOccurred];
    }
}

- (void)s832PairHeld:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    NSDictionary *pair = [self s832PairForTag:g.view.tag];
    if (!pair) return;
    NSMutableArray *pairs = [[DSPreferences sharedPreferences].pairs832 mutableCopy] ?: [NSMutableArray array];
    [pairs removeObject:pair];
    [DSPreferences sharedPreferences].pairs832 = pairs;
    if (!DS846On("toggles846") || DS834On("haptic834")) {
        UIImpactFeedbackGenerator *gen = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
        [gen impactOccurred];
    }
    [self setOpen:NO animated:YES];
}

#pragma mark 833 float hold

- (void)s833FloatHeld:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    [self s826ItemUp:g.view];
    if (_floatHoldHandler833) ((void(^)(void))_floatHoldHandler833)();
    [self setOpen:NO animated:YES];
}

#pragma mark 837 hold

#pragma mark - s837 Hold-to-New-Stage

- (void)install837 {
    [self s857Install];
    if (!_hold837 && _whitePill && DSStayedUp823 && [NSThread isMainThread] && DS837On("hold837")) {
        _hold837 = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(s837Held:)];
        _hold837.minimumPressDuration = 0.5;
        [_whitePill addGestureRecognizer:_hold837];
        [self a11y843Notch];
    }
}

- (void)s837Held:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    if (DS848On("pill848")) {
        if ([self s848StripGone]) {
            [_stripView removeFromSuperview];
            _stripView = nil;
            _open826 = NO;
            _open = NO;
            [self applyChevron];
        }
        [self s848Note:_open ? @"hold ignored: the strip is open" : @"hold: New Stage"];
    }
    if (!_open && !_draggingSlot && DS837On("hold837")) {
        _DSUserAction828 = 1;
        if (self.halfHandler) {
            if (!DS846On("toggles846") || DS834On("haptic834")) {
                UIImpactFeedbackGenerator *gen = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
                [gen impactOccurred];
            }
            self.halfHandler(1);
        }
    }
}

#pragma mark 838 swipe

- (void)s838Swiped:(UISwipeGestureRecognizer *)g {
    if (g.state == UIGestureRecognizerStateEnded && _open && !_draggingSlot) {
        [self setOpen:NO animated:YES];
    }
}

#pragma mark 848 notes

- (void)s848Note:(NSString *)note { (void)note; }

- (BOOL)s848StripGone {
    if (!_open || !_open826) return NO;
    return _stripView != nil;
}

#pragma mark 854 tab

- (BOOL)s854On { return DS854On("tab854"); }

#pragma mark - s854 Modern Tab

- (void)s854Ensure {
    if (_tab854) return;
    _tab854 = [[UIView alloc] initWithFrame:CGRectZero];
    _tab854.userInteractionEnabled = NO;
    _tab854.layer.cornerCurve = kCACornerCurveContinuous;
    _tab854.layer.maskedCorners = kCALayerMaxXMinYCorner | kCALayerMaxXMaxYCorner;
    _tab854.layer.shadowColor = UIColor.blackColor.CGColor;
    _tab854.layer.shadowOpacity = 0.2;
    _tab854.layer.shadowRadius = 4.0;
    _tab854.layer.shadowOffset = CGSizeMake(0, -1.0);
    _tabSheen854 = [CAGradientLayer layer];
    _tabSheen854.startPoint = CGPointMake(0.5, 0);
    _tabSheen854.endPoint = CGPointMake(1, 1);
    _tabSheenMask854 = [CAShapeLayer layer];
    [_tabSheen854 setMask:_tabSheenMask854];
    _tabEdge854 = [CAGradientLayer layer];
    _tabEdge854.startPoint = CGPointMake(0, 0);
    _tabEdge854.endPoint = CGPointMake(1, 1);
    _tabEdgeMask854 = [CAShapeLayer layer];
    _tabEdgeMask854.fillColor = UIColor.clearColor.CGColor;
    _tabEdgeMask854.strokeColor = UIColor.blackColor.CGColor;
    _tabEdgeMask854.lineWidth = 1.0;
    [_tabEdge854 setMask:_tabEdgeMask854];
    [_tab854.layer addSublayer:_tabSheen854];
    [_tab854.layer addSublayer:_tabEdge854];
    [self addSubview:_tab854];
}

- (void)s854Colors {
    if (![self s854On]) {
        [_tab854 removeFromSuperview];
        _tab854 = nil; _tabSheen854 = nil; _tabSheenMask854 = nil; _tabEdge854 = nil; _tabEdgeMask854 = nil;
        return;
    }
    [self s854Ensure];
    UIColor *white = [UIColor colorWithWhite:1.0 alpha:_darkMode ? 0.9 : 0.2];
    _tab854.backgroundColor = [UIColor colorWithWhite:_darkMode ? 0.1 : 1.0 alpha:0.9];
    _tabSheen854.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor clearColor].CGColor];
    _tabEdge854.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor systemTealColor].CGColor, (__bridge id)white.CGColor];
}

- (void)s854Layout {
    if (![self s854On] || !_tab854) return;
    CGRect pillFrame = [self whitePillFrame];
    _tab854.frame = CGRectMake(CGRectGetMaxX(pillFrame) - 8.0, CGRectGetMidY(pillFrame) - 28.0, 8.0, 56.0);
    _tab854.layer.cornerRadius = 4.0;
    _tab854.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:_tab854.bounds cornerRadius:4.0].CGPath;
    _tabSheen854.frame = CGRectMake(0, 0, 8.0, CGRectGetHeight(_tab854.bounds) * 0.5);
    _tabSheenMask854.frame = _tabSheen854.bounds;
    _tabSheenMask854.path = [UIBezierPath bezierPathWithRoundedRect:_tabSheen854.bounds cornerRadius:4.0].CGPath;
    _tabEdge854.frame = _tab854.bounds;
    _tabEdgeMask854.frame = _tab854.bounds;
    _tabEdgeMask854.path = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(_tab854.bounds, 0.5, 0.5) cornerRadius:4.0].CGPath;
    _tab854.alpha = _open ? 0.5 : 1.0;
}

- (void)s854Hint {
    if (!_tab854) return;
    if (DS846On("toggles846") && !DSFeature699On("hint846")) return;
    CABasicAnimation *a = [CABasicAnimation animationWithKeyPath:UIAccessibilityIsReduceMotionEnabled() ? @"opacity" : @"transform.scale"];
    a.fromValue = @1.0;
    a.toValue = @0.6;
    a.duration = 0.5;
    a.autoreverses = YES;
    a.repeatCount = HUGE_VALF;
    a.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    [_tab854.layer addAnimation:a forKey:@"hint854"];
}

#pragma mark 827 cap (pilllook)

#pragma mark - s827 Edge Pill (cap827)

- (void)refresh827 {
    if ([self s854On]) {
        if (_cap827 || _look827) {
            _look827 = NO;
            [_cap827.layer removeAllAnimations];
            [_cap827 removeFromSuperview];
            _cap827 = nil; _capBorder827 = nil; _capBorderMask827 = nil;
            _capSheen827 = nil; _capSheenMask827 = nil;
        }
        [self s854Colors];
        [self setNeedsLayout];
        if (!_hinted827) {
            _hinted827 = YES;
            DSFeature719MarkAction("tab854");
            [self s854Hint];
        }
        return;
    }
    BOOL look = DSStayedUp823 && [NSThread isMainThread] && DS827On("pilllook827");
    if (_look827 != look) {
        if (look) [self s827Install]; else [self s827Remove];
    }
}

- (void)s827Install {
    [_cap827 removeFromSuperview];
    _cap827 = [[UIView alloc] initWithFrame:CGRectZero];
    _cap827.userInteractionEnabled = NO;
    _cap827.layer.cornerCurve = kCACornerCurveContinuous;
    _cap827.layer.shadowColor = UIColor.blackColor.CGColor;
    _cap827.layer.shadowOpacity = 0.25;
    _cap827.layer.shadowRadius = 4.0;
    _cap827.layer.shadowOffset = CGSizeMake(0, 1.0);
    _capSheen827 = [CAGradientLayer layer];
    _capSheen827.startPoint = CGPointMake(0.5, 0);
    _capSheen827.endPoint = CGPointMake(1, 1);
    _capSheenMask827 = [CAShapeLayer layer];
    [_capSheen827 setMask:_capSheenMask827];
    _capBorder827 = [CAGradientLayer layer];
    _capBorder827.startPoint = CGPointMake(0, 0);
    _capBorder827.endPoint = CGPointMake(1, 1);
    _capBorderMask827 = [CAShapeLayer layer];
    _capBorderMask827.fillColor = UIColor.clearColor.CGColor;
    _capBorderMask827.strokeColor = UIColor.blackColor.CGColor;
    _capBorderMask827.lineWidth = 1.0;
    [_capBorder827 setMask:_capBorderMask827];
    [_cap827.layer addSublayer:_capSheen827];
    [_cap827.layer addSublayer:_capBorder827];
    [self insertSubview:_cap827 belowSubview:_whitePill];
    _look827 = YES;
    [self s827ApplyColors];
    [self applyChevron];
    [self setNeedsLayout];
    [self layoutIfNeeded];
    if (!_hinted827) { _hinted827 = YES; [self s827Hint]; }
}

- (void)s827Remove {
    BOOL was = _look827;
    _look827 = NO;
    [_cap827.layer removeAllAnimations];
    [_cap827 removeFromSuperview];
    _cap827 = nil; _capBorder827 = nil; _capBorderMask827 = nil; _capSheen827 = nil; _capSheenMask827 = nil;
    [self setDarkMode:_darkMode];
    [self applyChevron];
    [self setNeedsLayout];
    (void)was;
}

- (void)s827ApplyColors {
    if (!_look827) return;
    // 918: the cap sits below the white pill; make the pill transparent so the cap shows through
    _whitePill.backgroundColor = [UIColor clearColor];
    _whitePill.layer.borderWidth = 0;
    UIColor *white = [UIColor colorWithWhite:1.0 alpha:_darkMode ? 0.9 : 0.2];
    _cap827.backgroundColor = [UIColor colorWithWhite:_darkMode ? 0.1 : 1.0 alpha:0.9];
    _capBorder827.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor systemTealColor].CGColor, (__bridge id)white.CGColor];
    _capSheen827.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor clearColor].CGColor];
}

- (void)s827Layout {
    if (!_cap827) return;
    CGRect pillFrame = [self whitePillFrame];
    CGRect b = CGRectMake(CGRectGetMaxX(pillFrame) - 9.0, CGRectGetMidY(pillFrame) - 26.0, 6.0, 52.0);
    _cap827.bounds = CGRectMake(0, 0, 6.0, 52.0);
    _cap827.center = CGPointMake(CGRectGetMidX(b), CGRectGetMidY(b));
    _cap827.layer.cornerRadius = 3.0;
    _cap827.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:_cap827.bounds cornerRadius:3.0].CGPath;
    _capSheen827.frame = CGRectMake(0, 0, 6.0, 26.0);
    _capSheenMask827.frame = _capSheen827.bounds;
    _capSheenMask827.path = [UIBezierPath bezierPathWithRoundedRect:_capSheen827.bounds cornerRadius:3.0].CGPath;
    _capBorder827.frame = b;
    _capBorderMask827.frame = b;
    _capBorderMask827.path = [UIBezierPath bezierPathWithRoundedRect:CGRectInset(b, 0.5, 0.5) cornerRadius:3.0].CGPath;
}

- (void)s827Hint {
    if (!_cap827) return;
    if (DS846On("toggles846") && !DSFeature699On("hint846")) return;
    CABasicAnimation *a = [CABasicAnimation animationWithKeyPath:UIAccessibilityIsReduceMotionEnabled() ? @"opacity" : @"transform.scale"];
    a.fromValue = @1.0;
    a.toValue = @0.6;
    a.duration = 0.5;
    a.autoreverses = YES;
    a.repeatCount = HUGE_VALF;
    a.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];
    [_cap827.layer addAnimation:a forKey:@"hint827"];
}

- (void)s827PlusPanned:(UIPanGestureRecognizer *)g {
    UIView *view = g.view;
    UIView *host = view.superview;
    if (!host) return;
    CGPoint home = _dragHome827;
    switch (g.state) {
        case UIGestureRecognizerStateBegan: {
            _draggingSlot = YES;
            _dragHome827 = view.center;
            [host bringSubviewToFront:view];
            view.transform = CGAffineTransformMakeScale(1.1, 1.1);
            if (self.slotDragHandler) self.slotDragHandler(1, [g locationInView:nil]);
            break;
        }
        case UIGestureRecognizerStateChanged: {
            CGPoint t = [g translationInView:host];
            view.center = CGPointMake(home.x + t.x, home.y + t.y);
            if (self.slotDragHandler) self.slotDragHandler(2, [g locationInView:nil]);
            break;
        }
        default: {
            CGPoint t = [g translationInView:host];
            BOOL moved = g.state == UIGestureRecognizerStateEnded && hypot(t.x, t.y) > 8.0;
            _draggingSlot = NO;
            view.center = home;
            view.transform = CGAffineTransformIdentity;
            if (moved) { view.alpha = 0.0; [self setOpen:NO animated:YES]; }
            if (self.slotDragHandler) self.slotDragHandler(moved ? 3 : 4, [g locationInView:nil]);
            break;
        }
    }
}

#pragma mark 857 cycle

#pragma mark - s857 Cycle

- (void)s857Install {
    if (_swipeUp857 || !_whitePill || !DSStayedUp823 || ![NSThread isMainThread] || !DS857On("cycle857")) return;
    _swipeUp857 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(s857Swiped:)];
    _swipeUp857.direction = UISwipeGestureRecognizerDirectionUp;
    _swipeDown857 = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(s857Swiped:)];
    _swipeDown857.direction = UISwipeGestureRecognizerDirectionDown;
    [_whitePill addGestureRecognizer:_swipeUp857];
    [_whitePill addGestureRecognizer:_swipeDown857];
}

- (void)s857Swiped:(UISwipeGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateEnded || _open || _draggingSlot) return;
    if (!_cardTapHandler || !DS857On("cycle857")) return;
    if (self.willOpenHandler) self.willOpenHandler();
    NSInteger topLen = _top826.length, bottomLen = _bottom826.length;
    NSInteger dir = 0;
    BOOL allowSwap = NO;
    if (topLen != 0 && bottomLen != 0 && !_parkedTop826 && !_parkedBottom826) {
        dir = 3; allowSwap = YES;
    } else if (topLen != 0 && _parkedTop826) {
        dir = 1;
        if (g.direction == UISwipeGestureRecognizerDirectionUp || bottomLen == 0) { dir = 1; allowSwap = NO; }
        else if (!_parkedBottom826) { dir = 1; allowSwap = NO; }
    } else {
        dir = bottomLen == 0 ? -1 : (_parkedBottom826 ? 0 : -1);
        allowSwap = (bottomLen != 0 && !_parkedBottom826);
    }
    if (!allowSwap && !(DS830On("swap830"))) return;
    if (_cardTapHandler) ((void(^)(NSInteger))_cardTapHandler)(dir);
}

#pragma mark 843 a11y

#pragma mark - Accessibility

- (void)a11y843Notch {
    if (!_whitePill || ![NSThread isMainThread]) return;
    _whitePill.accessibilityTraits = UIAccessibilityTraitButton;
    _whitePill.accessibilityValue = _open ? @"Open" : nil;
    _whitePill.accessibilityHint = _hold837 ? @"Shows your stages. Hold to start a new stage." : @"Shows your stages.";
}

#pragma mark handlers

#pragma mark - Handlers

- (id)cardMenuHandler863 { return _cardMenuHandler863; }
- (void)setCardMenuHandler863:(id)h { _cardMenuHandler863 = h; }
- (id)closeAllHandler844 { return _closeAllHandler844; }
- (void)setCloseAllHandler844:(id)h { _closeAllHandler844 = h; }
- (id)floatHoldHandler833 { return _floatHoldHandler833; }
- (void)setFloatHoldHandler833:(id)h { _floatHoldHandler833 = h; }
- (id)pairOpenHandler832 { return _pairOpenHandler832; }
- (void)setPairOpenHandler832:(id)h { _pairOpenHandler832 = h; }
- (id)togglesHandler846 { return _togglesHandler846; }
- (void)setTogglesHandler846:(id)h { _togglesHandler846 = h; }
- (id)recentOpenHandler839 { return _recentOpenHandler839; }
- (void)setRecentOpenHandler839:(id)h { _recentOpenHandler839 = h; }

@end