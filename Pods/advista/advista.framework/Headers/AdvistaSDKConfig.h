//
//  AdvistaSDKConfig.h
//  advista
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaSDKConfig : NSObject

#pragma mark - 基础配置 (来自 AdvistaConfig)
@property (nonatomic, copy) NSString *appId;
@property (nonatomic, copy) NSString *bundleId;
@property (nonatomic, assign) BOOL debugMode;
//@property (nonatomic, assign) NSTimeInterval adExpiredTime;
//@property (nonatomic, assign) NSInteger maxCacheSize;
//@property (nonatomic, assign) NSInteger maxRetryCount;
@property (nonatomic, assign) BOOL location;
@property (nonatomic, assign) BOOL carrier;
@property (nonatomic, assign) BOOL enablePersonalized;
@property (nonatomic, assign) BOOL IDFV;
@property (nonatomic, assign) BOOL IDFA;

#pragma mark - 设备信息配置 (来自 AdvistaInitParams)
@property (nonatomic, copy, nullable) NSString *customIDFA;
@property (nonatomic, copy, nullable) NSString *customIDFV;
@property (nonatomic, copy, nullable) NSString *customCarrier;
@property (nonatomic, copy, nullable) NSString *customLocation;

+ (instancetype)sharedConfig;
- (void)configureWithAppId:(NSString *)appId bundleId:(NSString *)bundleId;
- (void)resetToDefaults;

@end

NS_ASSUME_NONNULL_END
