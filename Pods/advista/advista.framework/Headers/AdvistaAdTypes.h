#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * 广告类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaAdType) {
    AdvistaAdTypePopup = 1,
    AdvistaAdTypeBanner = 2,
    AdvistaAdTypeInterstitial = 6,
    AdvistaAdTypeSplash = 4,
    AdvistaAdTypeNative = 1,
    AdvistaAdTypeReward = 3
};

/**
 * 网络协议接受类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaAcceptNetworkProtocol) {
    AdvistaAcceptNetworkProtocolAll = 1,
    AdvistaAcceptNetworkProtocolHttps = 2,
    AdvistaAcceptNetworkProtocolHttp = 3
};

/**
 * 设备类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaDeviceType) {
    AdvistaDeviceTypeUnknown = 0,
    AdvistaDeviceTypeMobile = 1,
    AdvistaDeviceTypePad = 2
};

/**
 * 操作系统类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaOsType) {
    AdvistaOsTypeUnknown = 0,
    AdvistaOsTypeAndroid = 1,
    AdvistaOsTypeIos = 2
};

/**
 * 网络连接类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaConnectType) {
    AdvistaConnectTypeUnknown = 0,
    AdvistaConnectTypeEthernet = 1,
    AdvistaConnectTypeWifi = 2,
    AdvistaConnectTypeUnknownG = 3,
    AdvistaConnectTypeTwoG = 4,
    AdvistaConnectTypeThreeG = 5,
    AdvistaConnectTypeFourG = 6,
    AdvistaConnectTypeFiveG = 7
};

/**
 * 广告位场景枚举
 */
typedef NS_ENUM(NSInteger, AdvistaSpaceScene) {
    AdvistaSpaceSceneUnknown = 0,
    AdvistaSpaceSceneFeeds = 1,        // 原生
    AdvistaSpaceSceneBanner = 2,       // banner
    AdvistaSpaceSceneIncentive = 3,
    AdvistaSpaceSceneSplash = 4,       // 开屏
    AdvistaSpaceSceneTouch = 5,
    AdvistaSpaceSceneInterstitial = 6  // 插屏 一张图
};

/**
 * 竞价类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaBidType) {
    AdvistaBidTypeUnknown = 0,
    AdvistaBidTypeCpm = 1,
    AdvistaBidTypeCpc = 2
};

/**
 * 运营商类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaCarrierType) {
    AdvistaCarrierTypeUnknown = 0,
    AdvistaCarrierTypeMobile = 1,
    AdvistaCarrierTypeUnicom = 2,
    AdvistaCarrierTypeTelecom = 3
};

/**
 * 交互类型枚举
 */
typedef NS_ENUM(NSInteger, AdvistaInteractionType) {
    AdvistaInteractionTypeUnknown = 0,
    AdvistaInteractionTypeAppDownload = 1,
    AdvistaInteractionTypeDeeplink = 2,
    AdvistaInteractionTypeLandingUrl = 3,
    AdvistaInteractionTypeMiniProgram = 4,
    AdvistaInteractionTypeUniversalLinkUrl = 5
};

/**
 * 广告样式枚举
 */
typedef NS_ENUM(NSInteger, AdvistaAdStyle) {
    AdvistaAdStyleUnknown = 0,
    AdvistaAdStyleHorizontalBigImage = 1,
    AdvistaAdStyleHorizontalVideo = 2,
    AdvistaAdStyleVerticalBigImage = 3,
    AdvistaAdStyleVerticalVideo = 4,
    AdvistaAdStyleSquareBigImage = 5,
    AdvistaAdStyleSquareVideo = 6,
    AdvistaAdStyleHorizontal4_3BigImage = 7,
    AdvistaAdStyleHorizontal4_3Video = 8,
    AdvistaAdStyleVertical3_4BigImage = 9,
    AdvistaAdStyleVertical3_4Video = 10,
    AdvistaAdStyleHorizontal2_1BigImage = 11,
    AdvistaAdStyleHorizontal2_1Video = 12,
    AdvistaAdStyleVertical1_2BigImage = 13,
    AdvistaAdStyleVertical1_2Video = 14,
    AdvistaAdStyleHorizontal3_2BigImage = 15,
    AdvistaAdStyleHorizontal3_2Video = 16,
    AdvistaAdStyleVertical2_3BigImage = 17,
    AdvistaAdStyleVertical2_3Video = 18,
    AdvistaAdStyleAnyImage = 1000,
    AdvistaAdStyleAnyVideo = 1001
};

NS_ASSUME_NONNULL_END
