#import "ToastUtil.h"

@implementation ToastUtil

+ (UIWindow *)activeWindow {
    UIWindow *window = nil;

    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:[UIWindowScene class]]) {
                continue;
            }
            UIWindowScene *windowScene = (UIWindowScene *)scene;
            if (windowScene.activationState != UISceneActivationStateForegroundActive) {
                continue;
            }
            for (UIWindow *candidate in windowScene.windows) {
                if (candidate.isKeyWindow) {
                    window = candidate;
                    break;
                }
            }
            if (!window) {
                window = windowScene.windows.firstObject;
            }
            if (window) {
                break;
            }
        }
    }

    if (!window) {
        window = UIApplication.sharedApplication.keyWindow;
    }
    if (!window) {
        window = UIApplication.sharedApplication.windows.firstObject;
    }
    return window;
}

+ (void)showToast:(NSString *)message {
    [self showToast:message duration:1.6];
}

+ (void)showToast:(NSString *)message duration:(NSTimeInterval)duration {
    if (message.length == 0) {
        return;
    }

    dispatch_async(dispatch_get_main_queue(), ^{
        UIWindow *window = [self activeWindow];
        if (!window) {
            return;
        }

        UILabel *label = [[UILabel alloc] init];
        label.text = message;
        label.numberOfLines = 0;
        label.textAlignment = NSTextAlignmentCenter;
        label.textColor = UIColor.whiteColor;
        label.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
        label.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.78];
        label.layer.cornerRadius = 12;
        label.layer.masksToBounds = YES;
        label.alpha = 0.0;
        label.translatesAutoresizingMaskIntoConstraints = NO;
        [window addSubview:label];

        CGFloat maxWidth = MIN(window.bounds.size.width - 48.0, 320.0);
        [NSLayoutConstraint activateConstraints:@[
            [label.centerXAnchor constraintEqualToAnchor:window.centerXAnchor],
            [label.bottomAnchor constraintEqualToAnchor:window.safeAreaLayoutGuide.bottomAnchor constant:-40.0],
            [label.widthAnchor constraintLessThanOrEqualToConstant:maxWidth]
        ]];

        UIEdgeInsets padding = UIEdgeInsetsMake(10, 14, 10, 14);
        CGSize limitSize = CGSizeMake(maxWidth - padding.left - padding.right, CGFLOAT_MAX);
        CGRect textRect = [message boundingRectWithSize:limitSize
                                                options:NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading
                                             attributes:@{NSFontAttributeName: label.font}
                                                context:nil];
        CGRect finalFrame = CGRectMake(0, 0,
                                       ceil(textRect.size.width) + padding.left + padding.right,
                                       ceil(textRect.size.height) + padding.top + padding.bottom);
        label.bounds = finalFrame;

        [UIView animateWithDuration:0.2 animations:^{
            label.alpha = 1.0;
        } completion:^(__unused BOOL finished) {
            [UIView animateWithDuration:0.25
                                  delay:duration
                                options:UIViewAnimationOptionCurveEaseInOut
                             animations:^{
                label.alpha = 0.0;
            } completion:^(__unused BOOL finished2) {
                [label removeFromSuperview];
            }];
        }];
    });
}

@end
