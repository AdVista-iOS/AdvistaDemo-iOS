//
//  AdvistaAdDataCache.h
//  advista
//
//  Created by Advista Team on 2024/12/19.
//  Copyright © 2024 Advista. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "AdvistaAdDataProxy.h"

NS_ASSUME_NONNULL_BEGIN

@class AdvistaAdDataCache;

/**
 * 广告数据缓存监听器
 */
@protocol AdvistaAdDataCacheListener <NSObject>

/**
 * 素材加载完成回调
 */
- (void)onLoadFinished;

@end

/**
 * 广告数据缓存类
 * 用于提前加载网络素材（图片、视频封面等）
 */
@interface AdvistaAdDataCache : NSObject

/**
 * 广告数据代理
 */
@property (nonatomic, strong, readonly) AdvistaAdDataProxy *adDataProxy;

/**
 * 监听器
 */
@property (nonatomic, weak, nullable, readwrite) id<AdvistaAdDataCacheListener> listener;

/**
 * 是否准备就绪
 */
@property (nonatomic, assign, readonly) BOOL isReady;

/**
 * 初始化缓存
 * @param adDataProxy 广告数据代理
 * @param listener 监听器
 */
- (instancetype)initWithAdDataProxy:(AdvistaAdDataProxy *)adDataProxy
                           listener:(nullable id<AdvistaAdDataCacheListener>)listener;

/**
 * 开始加载素材
 */
- (void)startLoad;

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
 * 销毁缓存
 */
- (void)destroy;

@end

NS_ASSUME_NONNULL_END
