//
//  AdvistaAdDataModel.h
//  advista
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "AdvistaAdTypes.h"
#import "AdvistaAdDataProxy.h"
#import "AdvistaLogDataProxy.h"
#import "AdvistaAdDelegate.h"
#import "AdLoadParams.h"

NS_ASSUME_NONNULL_BEGIN

@class AdvistaAdDataModel;
@class AdvistaAdDataProxy;
@class AdvistaLogDataProxy;
@class AdvistaAdUploadTrackProxy;

@protocol AdvistaAdDataModelLoadListener <NSObject>
- (void)loadSuccess:(AdvistaAdDataProxy *)adDataProxy;
- (void)loadFailed:(NSInteger)code errorMsg:(NSString *)msg;
@end

@protocol AdvistaRewardVerifyListener <NSObject>
- (void)onSuccess;
- (void)onFailed:(NSInteger)code message:(NSString *)msg;
@end

@interface AdvistaAdDataModel : NSObject

@property (nonatomic, strong) AdvistaLogDataProxy *logDataProxy;
@property (nonatomic, strong, nullable) AdvistaAdDataProxy *adDataProxy;
@property (nonatomic, strong, nullable) AdvistaAdUploadTrackProxy *adUploadTrackProxy;

@property (nonatomic, copy, nullable) NSString *requestId;
@property (nonatomic, copy, nullable) NSString *sposId;
@property (nonatomic, assign) AdvistaAdType adType;
@property (nonatomic, assign) NSInteger width;
@property (nonatomic, assign) NSInteger height;
@property (nonatomic, weak, nullable) id<AdvistaAdDelegate> adListener;

- (instancetype)initWithAdDataProxy:(AdvistaAdDataProxy *)adDataProxy
                         logDataProxy:(AdvistaLogDataProxy *)logDataProxy;

- (instancetype)initWithRequestId:(NSString *)requestId
                            sposId:(NSString *)sposId
                            adType:(AdvistaAdType)adType
                             width:(NSInteger)width
                            height:(NSInteger)height
                       logDataProxy:(AdvistaLogDataProxy *)logDataProxy
                            timeOut:(NSInteger)timeOut
                         adListener:(nullable id<AdvistaAdDelegate>)adListener;

// 发起广告请求
- (void)loadAdWithListener:(id<AdvistaAdDataModelLoadListener>)loadListener;

// 上报曝光
- (void)doExposure;

// 上报点击，返回是否需要回调 onAdClicked
- (BOOL)uploadClickMonitorWithTouchDownX:(NSInteger)touchDownX
                              touchDownY:(NSInteger)touchDownY
                                touchUpX:(NSInteger)touchUpX
                                touchUpY:(NSInteger)touchUpY;

- (void)uploadDeepSuccessTrackMonitorWithTouchDownX:(NSInteger)touchDownX
                                         touchDownY:(NSInteger)touchDownY
                                           touchUpX:(NSInteger)touchUpX
                                           touchUpY:(NSInteger)touchUpY;

- (void)uploadDeepFailTrackMonitorWithTouchDownX:(NSInteger)touchDownX
                                      touchDownY:(NSInteger)touchDownY
                                        touchUpX:(NSInteger)touchUpX
                                        touchUpY:(NSInteger)touchUpY;

- (void)verifyRewardWithUserId:(nullable NSString *)userId
                        transId:(NSString *)transId
                      extraInfo:(nullable NSString *)extraInfo
                    adDataProxy:(AdvistaAdDataProxy *)proxy
                       listener:(id<AdvistaRewardVerifyListener>)listener;

@end

NS_ASSUME_NONNULL_END
