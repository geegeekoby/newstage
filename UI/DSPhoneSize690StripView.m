#import "DSPhoneSize690StripView.h"
#import "DSAppLibrary.h"
#import "DSConstants.h"
#import <QuartzCore/QuartzCore.h>

static const CGFloat kDS690StripWidth = 44.0;
static const CGFloat kDS690ItemHeight = 54.0;
static const CGFloat kDS690StripCornerRadius = 15.0;

@interface DSPhoneSize690StripView ()
@property (nonatomic, strong) CAGradientLayer *borderLayer;
@property (nonatomic, strong) CAGradientLayer *sheenLayer;
@end

@implementation DSPhoneSize690StripView {
    UILongPressGestureRecognizer *_longPress;
    UITapGestureRecognizer *_tapGesture;
    BOOL _reduceMotion;
}

- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        _reduceMotion = UIAccessibilityIsReduceMotionEnabled();
        _items = [NSMutableArray array];
        self.backgroundColor = UIColor.clearColor;
        self.layer.cornerRadius = kDS690StripCornerRadius;
        self.layer.cornerCurve = kCACornerCurveContinuous;
        self.clipsToBounds = YES;
        self.userInteractionEnabled = YES;

        _borderLayer = [CAGradientLayer layer];
        _borderLayer.startPoint = CGPointMake(0, 0);
        _borderLayer.endPoint = CGPointMake(1, 1);
        [self.layer addSublayer:_borderLayer];

        _sheenLayer = [CAGradientLayer layer];
        _sheenLayer.startPoint = CGPointMake(0.5, 0);
        _sheenLayer.endPoint = CGPointMake(0.5, 1);
        [self.layer addSublayer:_sheenLayer];

        _tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(handleTap:)];
        _tapGesture.cancelsTouchesInView = NO;
        [self addGestureRecognizer:_tapGesture];

        _longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPress:)];
        _longPress.minimumPressDuration = 0.5;
        _longPress.allowableMovement = 12.0;
        _longPress.cancelsTouchesInView = NO;
        [self addGestureRecognizer:_longPress];

        [self applyColors];
    }
    return self;
}

- (void)applyColors {
    BOOL dark = _darkMode;
    UIColor *white = [UIColor colorWithWhite:1.0 alpha:dark ? 0.10 : 0.22];
    self.backgroundColor = dark ? [UIColor colorWithWhite:0.10 alpha:0.92] : [UIColor colorWithWhite:0.92 alpha:0.94];
    _borderLayer.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor systemTealColor].CGColor, (__bridge id)white.CGColor];
    _sheenLayer.colors = @[(__bridge id)white.CGColor, (__bridge id)[UIColor clearColor].CGColor];
}

- (void)setDarkMode:(BOOL)darkMode {
    _darkMode = darkMode;
    [self applyColors];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    _borderLayer.frame = self.bounds;
    _sheenLayer.frame = self.bounds;

    CGFloat y = 5.0;
    for (UIControl *item in _items) {
        item.frame = CGRectMake(8.0, y, kDS690StripWidth - 16.0, 44.0);
        y += kDS690ItemHeight;
    }
}

- (void)setItems:(NSArray<UIControl *> *)items {
    for (UIControl *old in _items) [old removeFromSuperview];
    [_items removeAllObjects];
    for (UIControl *item in items) {
        [_items addObject:item];
        [self addSubview:item];
    }
    [self setNeedsLayout];
}

- (void)handleTap:(UITapGestureRecognizer *)g {
    CGPoint location = [g locationInView:self];
    for (UIControl *item in _items) {
        if (CGRectContainsPoint(item.frame, location)) {
            if (self.itemTapHandler) {
                self.itemTapHandler(item.tag, item.accessibilityLabel);
            }
            if (!_reduceMotion) {
                [UIView animateWithDuration:0.12 animations:^{
                    item.transform = CGAffineTransformMakeScale(0.92, 0.92);
                } completion:^(BOOL finished) {
                    [UIView animateWithDuration:0.28 delay:0 usingSpringWithDamping:0.7 initialSpringVelocity:0 options:0 animations:^{
                        item.transform = CGAffineTransformIdentity;
                    } completion:nil];
                }];
            }
            break;
        }
    }
}

- (void)handleLongPress:(UILongPressGestureRecognizer *)g {
    if (g.state != UIGestureRecognizerStateBegan) return;
    CGPoint location = [g locationInView:self];
    for (UIControl *item in _items) {
        if (CGRectContainsPoint(item.frame, location)) {
            UIImpactFeedbackGenerator *feedback = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleMedium];
            [feedback impactOccurred];
            if (self.itemHoldHandler) {
                self.itemHoldHandler(item.tag, item.accessibilityLabel);
            }
            break;
        }
    }
}

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
    if (!self.userInteractionEnabled || self.hidden || self.alpha < 0.01) return nil;
    if (![self pointInside:point withEvent:event]) return nil;

    // Allow touches on items
    for (UIControl *item in _items) {
        CGPoint inItem = [self convertPoint:point toView:item];
        if ([item pointInside:inItem withEvent:event]) return item;
    }

    // Allow touches on the strip itself
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesBegan:touches withEvent:event];
    UITouch *touch = touches.anyObject;
    CGPoint location = [touch locationInView:self];
    for (UIControl *item in _items) {
        CGPoint inItem = [self convertPoint:location toView:item];
        if ([item pointInside:inItem withEvent:event]) {
            [item sendActionsForControlEvents:UIControlEventTouchDown];
            break;
        }
    }
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesEnded:touches withEvent:event];
    UITouch *touch = touches.anyObject;
    CGPoint location = [touch locationInView:self];
    for (UIControl *item in _items) {
        CGPoint inItem = [self convertPoint:location toView:item];
        if ([item pointInside:inItem withEvent:event]) {
            [item sendActionsForControlEvents:UIControlEventTouchUpInside];
            break;
        }
    }
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesCancelled:touches withEvent:event];
    UITouch *touch = touches.anyObject;
    CGPoint location = [touch locationInView:self];
    for (UIControl *item in _items) {
        CGPoint inItem = [self convertPoint:location toView:item];
        if ([item pointInside:inItem withEvent:event]) {
            [item sendActionsForControlEvents:UIControlEventTouchCancel];
            break;
        }
    }
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [super touchesMoved:touches withEvent:event];
}

@end