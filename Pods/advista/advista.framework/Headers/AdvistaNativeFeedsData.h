#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "AdvistaAdDataProxy.h"

@class AdvistaSelfRenderAd;
@class AdvistaNativeVideoPlayerView;

@interface AdvistaNativeFeedsData : NSObject

@property (nonatomic, assign) BOOL shakeEnabled;

@property (nonatomic, strong) AdvistaAdDataProxy *adDataProxy;
@property (nonatomic, strong) AdvistaNativeVideoPlayerView *videoPlayerView;
@property (nonatomic, assign) BOOL isReady;

// 素材类型
@property (nonatomic, assign) NSInteger materialType; // 0: 图片, 1: 视频

- (instancetype)initWithSelfRenderAd:(AdvistaSelfRenderAd *)selfRenderAd
                         adDataProxy:(AdvistaAdDataProxy *)adDataProxy
                      videoPlayerView:(AdvistaNativeVideoPlayerView *)videoPlayerView;

// 获取素材信息
- (NSString *)getVideoUrl;
- (NSString *)getImageUrl;
- (NSString *)getIconUrl;
- (UIImage *)getAdsLogoBitmap;
- (NSString *)getDesc;
- (NSInteger)getECPM;
- (NSString *)getTitle;
- (NSString *)getCtaText;
- (NSString *)getLogoBitmap;
- (NSInteger)getMainImageWidth;
- (NSInteger)getMainImageHeight;
- (NSInteger)getMaterialType;
- (AdvistaNativeVideoPlayerView *)getVideoPlayer;

// 摇一摇支持
- (BOOL)supportShake;
- (void)setShakeWidth:(CGFloat)shakeWidth;
- (void)setShakeHeight:(CGFloat)shakeHeight;

// 注册自渲染视图
- (void)registerSelfRenderViews:(UIView *)selfRenderView
                     clickViews:(NSArray<UIView *> *)clickViews
                     shakeWidth:(CGFloat)shakeWidth
                    shakeHeight:(CGFloat)shakeHeight;

// 销毁
- (void)destroy;

@end
