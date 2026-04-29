#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "AdvistaSDKConfig.h"
#import "AdvistaInitParams.h"
#import "AdLoadParams.h"
#import "AdvistaAdDelegate.h"
#import "AdvistaSelfRenderAd.h"

NS_ASSUME_NONNULL_BEGIN

@protocol AdvistaInitListener <NSObject>
@required
- (void)onInitSuccess;
- (void)onInitFailed:(NSInteger)code errorMsg:(NSString *)errorMsg;
@end

@interface AdvistaSDK : NSObject

@property (nonatomic, class, readonly) BOOL isDebug;
//@property (nonatomic, strong) AdvistaInitParams *initParams;

+ (instancetype)sharedInstance;

- (void)setupWithConf:(AdvistaSDKConfig *) config
             listener:(id<AdvistaInitListener>)listener;

- (void)setupWithConf:(AdvistaSDKConfig *) config
           initParams:(nullable AdvistaInitParams *)initParams
             listener:(id<AdvistaInitListener>)listener;

- (void)loadSplashAdWithParams:(AdLoadParams *)params customBottomView:(nullable UIView*)customBottomView listener:(id<AdvistaAdDelegate>)listener;

- (void)loadInterstitialWithParams:(AdLoadParams*)params listener:(id<AdvistaAdDelegate>)listener;

- (void)loadNativeAdWithParams:(AdLoadParams *)params listener:(id<AdvistaAdDelegate>)listener;

- (void)loadRewardVideoWithParams:(AdLoadParams *)params listener:(id<AdvistaAdDelegate>)listener;

- (void)loadSelfRenderAdWithParams:(AdLoadParams *)params listener:(id<AdvistaSelfRenderAdListener>)listener;

+ (NSString *)getVersion;

+ (NSString *)getDeviceInfo;

@end

NS_ASSUME_NONNULL_END
