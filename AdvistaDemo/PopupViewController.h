#import <UIKit/UIKit.h>
#import <advista/advista.h>

NS_ASSUME_NONNULL_BEGIN

@interface PopupViewController : UIViewController <AdvistaAdDelegate, UITextFieldDelegate>
@property (nonatomic, assign) BOOL loadShow;
@property (nonatomic, strong, nullable) AdvistaTemplateAd *interstitialAd;
@end

NS_ASSUME_NONNULL_END
