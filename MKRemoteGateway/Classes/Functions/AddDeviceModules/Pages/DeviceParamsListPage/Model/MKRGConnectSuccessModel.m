//
//  MKRGConnectSuccessModel.m
//  MKRemoteGateway_Example
//
//  Created by aa on 2026/12/8.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKRGConnectSuccessModel.h"

#import "MKMacroDefines.h"

#import "MKRGDeviceModel.h"

#import "MKScannerDeviceDatabaseManager.h"

@implementation MKRGConnectSuccessModel

#pragma mark - MKScannerConnectSuccessProtocol
- (NSString *)deviceName {
    return SafeStr(self.deviceModel.deviceName);
}

- (void)setDeviceName:(NSString *)deviceName {
    self.deviceModel.deviceName = SafeStr(deviceName);
}

- (void)saveDeviceWithSucBlock:(void (^)(void))sucBlock
                   failedBlock:(void (^)(NSError *error))failedBlock {
    [MKScannerDeviceDatabaseManager insertDeviceList:@[self.deviceModel]
                                          config:[MKRGDeviceModel dbConfig]
                                        sucBlock:sucBlock
                                     failedBlock:failedBlock];
}

- (NSString *)backViewControllerClassName {
    return @"MKRGDeviceListController";
}

- (NSString *)addDeviceSuccessNotificationName {
    return @"mk_rg_addNewDeviceSuccessNotification";
}

- (id)deviceModelForNotification {
    MKRGDeviceModel *deviceModel = [[MKRGDeviceModel alloc] init];
    deviceModel.deviceType = self.deviceModel.deviceType;
    deviceModel.clientID = self.deviceModel.clientID;
    deviceModel.deviceName = self.deviceModel.deviceName;
    deviceModel.subscribedTopic = self.deviceModel.subscribedTopic;
    deviceModel.publishedTopic = self.deviceModel.publishedTopic;
    deviceModel.macAddress = self.deviceModel.macAddress;
    deviceModel.lwtStatus = self.deviceModel.lwtStatus;
    deviceModel.lwtTopic = self.deviceModel.lwtTopic;
    deviceModel.onLineState = MKRGDeviceModelStateOnline;
    return deviceModel;
}

@end
