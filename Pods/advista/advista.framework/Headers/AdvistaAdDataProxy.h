#import <Foundation/Foundation.h>
@class AdvistaBidResponse;
@class AdvistaAdBean;
@class AdvistaBudgetData;
@class AdvistaCtrClickCountUpperLimitItem;

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaAdDataProxy : NSObject

- (instancetype)initWithResponse:(AdvistaBidResponse *)response;

@property (nonatomic, strong, readonly) AdvistaBidResponse *response;

- (NSInteger)getErrorCode;
- (nullable NSString *)getErrorMsg;
- (nullable NSString *)getRequestId;
- (BOOL)hasAd;
- (NSString *)getSlotId;
- (BOOL)hasVideo;
- (nullable NSString *)getVideoUrl;
- (nullable NSString *)getVideoCoverUrl;
- (BOOL)hasImage;
- (BOOL)hasLogoInfo;
- (NSInteger)getAdCount;
- (NSInteger)getBidPrice;
- (NSInteger)getBidType;
- (NSInteger)getGroupFilterId;
- (NSInteger)getBtnInteractionType;
- (nullable NSString *)getDeepLinkUrl;
- (nullable NSString *)getLandingUrl;
- (nullable NSString *)getAdImageUrl;
- (nullable NSString *)getAdTitle;
- (nullable NSString *)getAdDescription;
- (NSInteger)getSpaceScene;
- (BOOL)isFeedsAd;
- (NSInteger)getAdStyle;
- (nullable NSString *)getAdLogoTitle;
- (NSString *)getCtaText;
- (nullable NSString *)getAdLogoImageUrl;
- (NSInteger)getAdImageWidth;
- (NSInteger)getAdImageHeight;
- (nullable NSArray<NSString *> *)getAdViewMonitorUrls;
- (nullable NSArray<NSString *> *)getAdClickMonitorUrls;
- (nullable NSArray<NSString *> *)getAdDeepTrackSuccessMonitorUrls;
- (nullable NSArray<NSString *> *)getAdDeepTrackFailMonitorUrls;
- (NSInteger)getAdSensitivityLevel;
- (double)getAdShakeAccelerationThreshold;
- (double)getAdShakeRotationAngleThreshold;
- (double)getAdShakeOperationTime;
- (NSInteger)getShakeAutoInvalid;
- (NSInteger)getShakeInvalidTime;
- (NSInteger)getAdScreenType;
- (NSInteger)getAdSlotShowType;
- (NSInteger)getDrawType;
- (nullable NSString *)getAdTemplateType;
- (NSInteger)getAdSettingCrType;
- (BOOL)getAdResetSensitivityAfterResponse;
- (NSInteger)getAdSplashScreenRedirectBehavior;
- (BOOL)getAdInterstitialAutoClose;
- (NSInteger)getAdClickRegion;
- (NSInteger)getAdMaterialType;
- (NSInteger)getAdAutoCloseCountdown;
- (NSInteger)getAdExpireTimeout;
- (NSInteger)getTrackInterval;
- (NSInteger)getTrackMaxRetryTimeout;
- (NSInteger)getTrackMaxRetryCount;
- (BOOL)isClickCallbackSwitch;
- (double)getClickCallbackRate;
- (BOOL)enableShakeBothWays;
- (NSInteger)getRewardSetting;
- (nullable NSString *)getRewardName;
- (NSInteger)getRewardCount;
- (BOOL)isServerVerify;
- (nullable NSString *)getCallbackUrl;
- (NSInteger)getRewardCountdownVideo;
- (NSInteger)getRewardCountdownImage;
- (NSInteger)getInterstitialRedirectBehavior;
- (nullable AdvistaBudgetData *)getBudgetData;

// 点击率优化相关方法
- (BOOL)isCtrOptimization;
- (BOOL)isCtrFrequencyLimit;
- (NSInteger)getCtrTriggerMode;
- (double)getCtrAutoTriggerDelayMin;
- (double)getCtrAutoTriggerDelayMax;
- (double)getCtrTriggerProbability;
- (double)getCtrTriggerInterval;
- (nullable NSArray<AdvistaCtrClickCountUpperLimitItem *> *)getCtrClickCountUpperLimitTime;

@property (nonatomic, copy) NSString *adType;
@property (nonatomic, copy) NSString *sposId;
@property (nonatomic, copy) NSString *requestId;
@property (nonatomic, copy) NSString *price;
@property (nonatomic, copy) NSString *creativeId;
// 可根据业务补充更多字段
- (NSDictionary *)getAdsInfoJson;

@end

NS_ASSUME_NONNULL_END
