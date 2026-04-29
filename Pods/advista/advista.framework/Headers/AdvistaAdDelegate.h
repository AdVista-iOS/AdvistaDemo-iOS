#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class AdvistaTemplateAd;
@class AdvistaRewardInfo;

@protocol AdvistaAdDelegate <NSObject>
@required
/// 广告加载成功
- (void)onAdLoaded:(AdvistaTemplateAd *)ad;
/// 广告的加载的各种错误信息
- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(NSString *)errorMsg;
/// 广告展示的错误信息
- (void)onShowError:(NSInteger)code errorMsg:(NSString *)errorMsg;
/// 点击了广告
- (void)onAdClicked;
/// 关闭了广告
- (void)onAdClosed;
/// 广告曝光了
- (void)onAdExposure;
/// 广告资源加载成功
- (void)onResourceReady;
@optional
/// 激励视频奖励验证结果
- (void)onRewardVerify:(AdvistaRewardInfo *)rewardInfo;
/// 视频播放结束
- (void)onVideoPlayFinished;
@end

NS_ASSUME_NONNULL_END
