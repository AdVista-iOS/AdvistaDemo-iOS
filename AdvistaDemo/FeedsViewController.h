#import <UIKit/UIKit.h>

@class AdvistaTemplateAd;
@protocol AdvistaAdDelegate;

NS_ASSUME_NONNULL_BEGIN

@interface FeedsViewController : UIViewController <AdvistaAdDelegate, UITextFieldDelegate>
@property (nonatomic, assign) BOOL loadShow;
@property (nonatomic, assign) BOOL isLoading;
@property (nonatomic, strong, nullable) AdvistaTemplateAd *feedsAd;
@end

NS_ASSUME_NONNULL_END
