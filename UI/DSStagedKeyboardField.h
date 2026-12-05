#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@protocol DSStagedKeyboardTarget;

@interface DSStagedKeyboardField : UITextField
{
  BOOL _suppressEnd;
  BOOL _forwardingEdit;
  id<DSStagedKeyboardTarget> _keyTarget;
}
- (BOOL)hasText;
- (BOOL)becomeFirstResponder;
- (void)insertText:(id)arg1;
- (void)deleteBackward;
- (BOOL)textField:(id)arg1 shouldChangeCharactersInRange:(id)arg2 replacementString:(id)arg3;
- (BOOL)textFieldShouldReturn:(id)arg1;
- (void)replaceRange:(id)arg1 withText:(id)arg2;
- (BOOL)resignFirstResponder;
- (id)keyTarget;
- (void)setKeyTarget:(id)arg1;
- (BOOL)suppressEnd;
- (void)setSuppressEnd:(id)arg1;
- (BOOL)forwardingEdit;
- (void)setForwardingEdit:(id)arg1;
@end
