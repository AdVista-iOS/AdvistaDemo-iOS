#import <UIKit/UIKit.h>
#import "AdvistaAdDataProxy.h"
#import <CoreMotion/CoreMotion.h>
#import "AdvistaAdViewDelegate.h"
#import "AdvistaAdDataCache.h"
#import <AVFoundation/AVFoundation.h>
#import "AdLoadParams.h"

NS_ASSUME_NONNULL_BEGIN

// Forward declarations
@class AdvistaClickOptimizeProxy;
@protocol AdvistaClickOptimizeListener;

// Forward declaration for AdvistaClickScene (defined in AdvistaLogUtils.h)
// 使用前向声明避免模块化头文件问题
// 注意：常量 AdvistaClickSceneUser 等需要在 .m 文件中通过导入 AdvistaLogUtils.h 使用
typedef NSString * AdvistaClickScene NS_STRING_ENUM;

@interface AdvistaBaseAdView : UIView <AdvistaAdDataCacheListener, AdvistaClickOptimizeListener>

@property (nonatomic, strong) AdvistaAdDataProxy *adDataProxy;
@property (nonatomic, strong) id<AdvistaAdViewDelegate> viewListener;
@property (nonatomic, assign) BOOL isOpen;
@property (nonatomic, assign) CGFloat mScale;
@property (nonatomic, assign) NSInteger leftMargin;
@property (nonatomic, assign) NSInteger topMargin;
@property (nonatomic, assign) BOOL isMute;
@property (nonatomic, assign) BOOL isDestroyed;
@property (nonatomic, strong, nullable) AdvistaClickOptimizeProxy *clickOptimizeProxy; // 点击率优化代理

// 摇动传感器相关（通过统一管理器获取数据）
@property (nonatomic, assign) NSTimeInterval lastShakeTime;
@property (nonatomic, assign) NSTimeInterval lastAccelerometerTime;
@property (nonatomic, assign) BOOL hasClicked;

@property (nonatomic, assign) AdLoadParams *loadParams;
// 摇动检测参数
@property (nonatomic, assign) double shakeAccelerationThreshold;  // 加速度阈值
@property (nonatomic, assign) int shakeRotationAngleThreshold;    // 旋转角度阈值
@property (nonatomic, assign) NSTimeInterval shakeOperationTime;  // 摇动操作时间间隔
@property (nonatomic, assign) NSTimeInterval accelerometerInterval; // 双向摇动检测窗口

// 双向摇动检测
@property (nonatomic, assign) BOOL enableShakeBothWays;
@property (nonatomic, strong) NSMutableArray<NSNumber *> *lastAccelerometerValues;
@property (nonatomic, strong) NSMutableArray<NSNumber *> *lastShakeAngle;
@property (nonatomic, copy) AdvistaClickScene clickScene;
@property (nonatomic, assign) float angle0, angle1, angle2;
@property (nonatomic, assign) NSTimeInterval timestamp;

// 视频预加载相关属性
@property (nonatomic, strong) AVPlayer *videoPlayer;
@property (nonatomic, strong) AVPlayerLayer *videoPlayerLayer;
@property (nonatomic, strong) AVPlayerItem *videoPlayerItem;
@property (nonatomic, assign) BOOL isVideoPreloaded;
@property (nonatomic, assign) BOOL shouldAutoPlay; // 标记是否应该自动播放（用于后台恢复）

/**
 * 广告数据缓存
 */
@property (nonatomic, strong, nullable) AdvistaAdDataCache *adDataCache;
/**
 * 资源是否准备就绪
 */
@property (nonatomic, assign, readonly) BOOL isResourceReady;

@property (nonatomic, assign, readonly) BOOL isImageReady;


//- (instancetype)initWithAdDataProxy:(AdvistaAdDataProxy *)proxy listener:(id<AdvistaAdViewListener>)listener;

- (instancetype)initWithAdDataProxy:(AdvistaAdDataProxy *)proxy
                           loadParams:(AdLoadParams *)loadParams
                            listener:(id<AdvistaAdViewDelegate>)listener;


// 子类重写
- (void)initUI;

// 交互监听
- (void)setInterActionListener:(UIView *)view;

// 摇一摇支持（子类可重写）
- (BOOL)supportShake;
- (BOOL)supportAutoClose;
- (BOOL)allAreaClick;
- (BOOL)isShakeAutoInvalid;
- (NSInteger)getShakeInvalidTime;

// 摇一摇动画（可选）
- (void)startShakeAnimation:(UIView *)view;
- (void)startShakeSensor;

// 生命周期
- (void)pauseAd;
- (void)resumeAd;
- (void)destroyAd;

// 恢复摇一摇动画（由 AdvistaTemplateAd 在应用回到前台时调用，子类可重写此方法）
- (void)resumeShakeAnimations;

- (void)renderWithAdDataProxy;

- (void)show;


- (void)stopShakeSensor;

// 图片加载方法
- (void)loadImageFromURL:(NSString *)urlString intoImageView:(UIImageView *)imageView;
- (void)loadImageFromURL:(NSString *)urlString intoImageView:(UIImageView *)imageView withBlur:(BOOL)enableBlur;
- (void)loadImageFromURL:(NSString *)urlString intoImageView:(UIImageView *)imageView withBlur:(BOOL)enableBlur blurRadius:(CGFloat)blurRadius;

/**
 * 资源准备就绪后的渲染方法（子类重写）
 */
- (void)renderWithCachedResources;

/**
 * 获取 CTA 按钮（子类重写）
 * @return CTA 按钮视图，如果不存在则返回 nil
 */
- (nullable UIView *)getCtaButton;

/**
 * 开始加载资源
 */
- (void)startLoadResources;

/**
 * 获取广告图片
 */
- (nullable UIImage *)getAdImage;

/**
 * 获取Logo图片
 */
- (nullable UIImage *)getLogoImage;

/**
 * 获取视频封面图片
 */
- (nullable UIImage *)getVideoCoverImage;

/**
 * 摇一摇检测到时的回调（子类可重写）
 */
- (void)onShakeDetected;

- (void)checkReady;

// 视频预加载方法
- (void)preloadVideoWithURL:(NSURL *)videoURL;
- (void)setupVideoPlayerLayer;
- (void)startVideoPlayback;
- (void)stopVideoPlayback;
- (void)cleanupVideoPlayer;

// 在现有的方法声明后添加
//- (void)showInWindow:(nonnull UIWindow *)window bottomView:(nullable UIView *)bottomView;

/**
 * 处理优化点击
 * @param ctaButton CTA按钮视图
 * @param click 是否为用户点击（true:用户点击, false:自动触发）
 */
- (void)doOptimizeClick:(UIView *)ctaButton click:(BOOL)click;

/**
 * 执行优化点击检测，但不触发 skip 回调（由调用方自行决定后续关闭/弹窗等逻辑）
 * 参照 Android 的 BaseAdView#doOptimizeClickWithoutSkip
 *
 * @param ctaButton CTA按钮视图
 * @param click 是否为用户点击（true:用户点击, false:自动触发）
 * @param completion 检测完成回调：YES 表示触发了优化点击/摇一摇等动作（上层不应继续走关闭逻辑）；NO 表示未触发（上层按正常逻辑处理）
 */
- (void)doOptimizeClickWithoutSkip:(UIView *)ctaButton
                            click:(BOOL)click
                       completion:(nullable void (^)(BOOL hasTriggeredMisclick))completion;

@end

NS_ASSUME_NONNULL_END 
