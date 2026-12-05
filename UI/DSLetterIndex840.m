#import "DSLetterIndex840.h"

@interface DSLetterIndex840 ()
@property (nonatomic, strong) NSMutableArray *labels;  // _labels
@end

@implementation DSLetterIndex840

- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        _letters = @[];
        _labels = [NSMutableArray array];
        _pick840 = 0;
        _textColor840 = nil;
    }
    return self;
}

- (void)setLetters:(NSArray *)letters {
    if ([_letters isEqualToArray:letters]) return;
    _letters = [letters copy];
    for (UILabel *label in _labels) [label removeFromSuperview];
    _labels = [NSMutableArray array];
    for (id letter in _letters) {
        UILabel *label = [[UILabel alloc] initWithFrame:CGRectZero];
        label.text = letter;
        label.textAlignment = NSTextAlignmentCenter;
        label.font = [UIFont systemFontOfSize:11.0 weight:UIFontWeightSemibold];
        UIColor *color = self.textColor840 ?: UIColor.systemBlueColor;
        label.textColor = color;
        label.userInteractionEnabled = NO;
        [self addSubview:label];
        [_labels addObject:label];
    }
    self.isAccessibilityElement = YES;
    self.accessibilityLabel = @"Section index";
    self.accessibilityTraits = UIAccessibilityTraitAdjustable;
    [self setNeedsLayout];
}

- (void)setTextColor840:(UIColor *)textColor840 {
    _textColor840 = textColor840;
    for (UILabel *label in _labels) label.textColor = textColor840;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    NSUInteger count = _labels.count;
    CGFloat rowH = count ? CGRectGetHeight(self.bounds) / (CGFloat)count : 0.0;
    CGFloat w = CGRectGetWidth(self.bounds);
    [_labels enumerateObjectsUsingBlock:^(UILabel *label, NSUInteger idx, BOOL *stop) {
        label.frame = CGRectMake(0.0, (CGFloat)idx * rowH, w, rowH);
    }];
}

- (void)pick:(UIGestureRecognizer *)gesture {
    NSUInteger count = _labels.count;
    if (count == 0) return;
    CGPoint p = [gesture locationInView:self];
    CGFloat rowH = CGRectGetHeight(self.bounds) / (CGFloat)count;
    if (rowH <= 1.0) rowH = 1.0;
    NSInteger idx = (NSInteger)(p.y / rowH);
    if (idx >= (NSInteger)count) idx = (NSInteger)count - 1;
    if (idx < 0) idx = 0;
    if ((NSUInteger)idx != _pick840) {
        _pick840 = (NSUInteger)idx;
        self.accessibilityValue = _letters[idx];
        [self sendActionsForControlEvents:UIControlEventValueChanged];
    }
}

- (void)accessibilityIncrement {
    if (_pick840 + 1 < _letters.count) {
        _pick840 += 1;
        self.accessibilityValue = _letters[_pick840];
        [self sendActionsForControlEvents:UIControlEventValueChanged];
    }
}

- (void)accessibilityDecrement {
    if (_pick840 < 1) return;
    _pick840 -= 1;
    self.accessibilityValue = _letters[_pick840];
    [self sendActionsForControlEvents:UIControlEventValueChanged];
}

@end