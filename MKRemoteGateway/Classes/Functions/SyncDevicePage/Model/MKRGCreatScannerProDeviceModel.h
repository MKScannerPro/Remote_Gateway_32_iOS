//
//  MKRGCreatScannerProDeviceModel.h
//  MKRemoteGateway_Example
//
//  Created by aa on 2026/9/11.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface MKRGCreatScannerProDeviceModel : NSObject

@property (nonatomic, copy)NSString *macAddress;

/*
 设备类型
 0:MKGW-mini 01
 1:MK107
 2:MK110 Plus 01
 */
@property (nonatomic, assign)NSInteger deviceType;

/// 设备在本地存储的名字
@property (nonatomic, copy)NSString *macName;

/// 设备的遗言主题
@property (nonatomic, copy)NSString *lastWillTopic;

/// 设备的发布主题
@property (nonatomic, copy)NSString *publishTopic;

/// 设备的订阅主题
@property (nonatomic, copy)NSString *subscribeTopic;

- (NSDictionary *)params;

@end

NS_ASSUME_NONNULL_END
