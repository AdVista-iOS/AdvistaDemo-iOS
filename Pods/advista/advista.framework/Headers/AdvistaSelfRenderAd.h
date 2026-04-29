#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <advista/AdvistaAdDataProxy.h>
#import <advista/AdvistaAdViewDelegate.h>
#import <advista/AdLoadParams.h>
#import <advista/AdvistaAdDataModel.h>

@class AdvistaSelfRenderAd;
@class AdvistaSelfRenderView;
@class AdvistaNativeFeedsData;

@protocol AdvistaSelfRenderAdListener <NSObject>
- (void)onSelfRenderAdLoaded:(AdvistaNativeFeedsData *)nativeFeedsData;
- (void)onSelfRenderAdLoadError:(NSInteger)code message:(NSString *)message;
- (void)onSelfRenderAdClosed;
- (void)onSelfRenderAdExposure;
- (void)onSelfRenderAdExposureFailed:(NSInteger)code message:(NSString *)message;
- (void)onSelfRenderAdClicked;
@end

@interface AdvistaSelfRenderAd : NSObject <AdvistaAdViewDelegate, AdvistaAdDataModelLoadListener>

@property (nonatomic, strong) id<AdvistaSelfRenderAdListener> listener;
@property (nonatomic, strong) AdvistaAdDataProxy *adDataProxy;
@property (nonatomic, strong, nullable) AdvistaAdDataModel *adDataModel;
@property (nonatomic, strong) AdvistaSelfRenderView *adView;
@property (nonatomic, assign) BOOL isExposed;
@property (nonatomic, assign) BOOL isDestroyed;
@property (nonatomic, assign) BOOL isShow;

// 广告过期时间管理
@property (nonatomic, assign, readonly) NSTimeInterval adLoadTime;
@property (nonatomic, assign, readonly) NSTimeInterval adExpiredTime;

// 触摸坐标记录
@property (nonatomic, assign, readonly) NSInteger touchDownX;
@property (nonatomic, assign, readonly) NSInteger touchDownY;
@property (nonatomic, assign, readonly) NSInteger touchUpX;
@property (nonatomic, assign, readonly) NSInteger touchUpY;

- (instancetype)initWithRequestId:(NSString *)requestId
                            params:(AdLoadParams *)params
                          listener:(id<AdvistaSelfRenderAdListener>)listener;

- (void)loadAd;
- (void)registerSelfRenderViews:(UIView *)selfRenderView
                     clickViews:(NSArray<UIView *> *)clickViews
                     shakeWidth:(CGFloat)shakeWidth
                    shakeHeight:(CGFloat)shakeHeight;
- (void)closeAd;
- (void)destroy;

// 生命周期管理
- (void)pauseAd;
- (void)resumeAd;

@end
