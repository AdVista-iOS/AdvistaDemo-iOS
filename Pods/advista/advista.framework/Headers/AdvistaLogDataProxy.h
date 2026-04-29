#import <Foundation/Foundation.h>
@class AdvistaAdDataProxy;

@interface AdvistaLogDataProxy : NSObject

@property (nonatomic, assign) NSTimeInterval requestStartTime;

- (void)saveParam:(NSString *)key value:(NSString *)value;
- (void)saveDataParamsWithAdDataProxy:(AdvistaAdDataProxy *)adDataProxy;
- (void)saveUserClickScene:(NSString *)value;
- (NSDictionary *)getAdsInfoJson;
- (NSDictionary *)getAdsInfoJsonWithErrMsg:(NSString *)errMsg;
- (NSDictionary *)getAdsInfoJsonWithMedia;
- (NSDictionary *)getAdsRequestJson;

@end
