#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <advista/AdvistaAdTypes.h>
#import <advista/AdLoadParams.h>
#import <advista/AdvistaAdDelegate.h>
#import <advista/AdvistaBaseAdView.h>
#import <advista/AdvistaAdViewDelegate.h>
#import <advista/AdvistaLogDataProxy.h>
#import <advista/AdvistaAdDataModel.h>


NS_ASSUME_NONNULL_BEGIN

@class AdvistaTemplateAd;
@class AdvistaBidResponse;
@class AdvistaAdBean;
@class AdvistaSlotData;
@class AdvistaBudgetData;
@class AdvistaAdDataProxy;
@class AdvistaBaseAdView;
@class AdvistaAdViewListener;

/**
 * 广告模板基类
 */
@interface AdvistaTemplateAd : NSObject<AdvistaAdViewDelegate,AdvistaAdDataModelLoadListener>

// 在 @interface 中添加
@property (nonatomic, strong, nullable) AdvistaAdDataModel *adDataModel;

/**
 * 广告位ID
 */
@property (nonatomic, copy, readonly) NSString *placementId;

/**
 * 广告类型
 */
@property (nonatomic, assign, readonly) AdvistaAdType adType;

/**
 * 代理对象
 */
@property (nonatomic, weak, nullable) id<AdvistaAdDelegate> listener;

/**
 * 是否已加载
 */
@property (nonatomic, assign) BOOL isLoaded;

/**
 * 是否正在展示
 */
@property (nonatomic, assign) BOOL isShowing;

/**
 * 是否准备就绪
 */
@property (nonatomic, assign) BOOL isReady;

/**
 * 是否已销毁
 */
@property (nonatomic, assign) BOOL isDestroyed;

/**
 * 是否已曝光
 */
@property (nonatomic, assign) BOOL isExposed;

/**
 * 广告响应数据
 */
@property (nonatomic, strong,  nullable) AdvistaBidResponse *adResponse;

/**
 * 广告数据
 */
@property (nonatomic, strong) NSDictionary *adData;

/**
 * 广告数据代理
 */
@property (nonatomic, strong, nullable) AdvistaAdDataProxy *adDataProxy;

/**
 * 广告数据代理
 */
@property (nonatomic, strong, nullable) AdvistaLogDataProxy *logProxy;

/**
 * 广告加载参数
 */
@property (nonatomic, strong, nullable) AdLoadParams *loadParams;

/**
 * 请求ID（UUID生成）
 */
@property (nonatomic, copy) NSString *requestId;

/**
 * 广告加载成功时间（时间戳）
 */
@property (nonatomic, assign) NSTimeInterval adLoadSuccessTime;

/**
 * 广告展示视图
 */
@property (nonatomic, strong, nonnull) AdvistaBaseAdView *adView;

/**
 * 初始化广告
 * @param placementId 广告位ID
 * @param adType 广告类型
 * @return 广告实例
 */
- (instancetype)initWithPlacementId:(NSString *)placementId adType:(AdvistaAdType)adType;

/**
 * 初始化广告（使用AdLoadParams）
 * @param loadParams 广告加载参数
 * @param listener 广告监听器
 * @return 广告实例
 */
- (instancetype)initWithLoadParams:(AdLoadParams *)loadParams  adType:(AdvistaAdType)adType listener:(id<AdvistaAdDelegate>)listener;

- (void)disablePopGestureForWindow:(UIWindow *)window;
/**
 * 加载广告
 */
- (void)loadAd;

/**
 *渲染adView
 */
- (void)renderAdView;

/**
 * 展示广告
 * @param window 展示窗口
 */
- (void)showAdInWindow:(UIWindow *)window;

/**
 * 关闭广告
 */
- (void)closeAd;

/**
 * 销毁广告
 */
- (void)destroy;


// 触摸坐标记录
@property (nonatomic, assign) NSInteger touchDownX;
@property (nonatomic, assign) NSInteger touchDownY;
@property (nonatomic, assign) NSInteger touchUpX;
@property (nonatomic, assign) NSInteger touchUpY;

/**
 * 处理错误
 * @param error 错误信息
 */
- (void)handleError:(NSError *)error;

/**
 * 处理点击事件
 */
- (void)handleClick;

/**
 * 处理关闭事件
 */
- (void)handleClose;

/**
 * 获取广告视图（用于添加到自定义布局中）
 * @return 广告视图，如果未加载则返回 nil
 */
- (nullable AdvistaBaseAdView *)getAdView;

- (NSInteger)getECPM;

#pragma mark - Response Data Access

/**
 * 获取第一个广告数据
 * @return 第一个广告数据，如果没有则返回nil
 */
- (nullable AdvistaAdBean *)firstAd;

/**
 * 获取所有广告数据
 * @return 所有广告数据数组，如果没有则返回nil
 */
- (nullable NSArray<AdvistaAdBean *> *)allAds;

/**
 * 获取广告位数据
 * @return 广告位数据，如果没有则返回nil
 */
- (nullable AdvistaSlotData *)slotData;

/**
 * 获取预算数据
 * @return 预算数据，如果没有则返回nil
 */
- (nullable AdvistaBudgetData *)budgetData;

/**
 * 获取请求ID
 * @return 请求ID，如果没有则返回nil
 */
- (nullable NSString *)requestId;

/**
 * 获取交易ID
 * @return 交易ID，如果没有则返回nil
 */
- (nullable NSString *)tradeId;

@end

NS_ASSUME_NONNULL_END
