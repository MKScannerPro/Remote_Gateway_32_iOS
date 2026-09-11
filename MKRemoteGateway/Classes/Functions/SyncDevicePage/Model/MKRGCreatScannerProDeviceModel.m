//
//  MKRGCreatScannerProDeviceModel.m
//  MKRemoteGateway_Example
//
//  Created by aa on 2026/9/11.
//  Copyright © 2026 aadyx2007@163.com. All rights reserved.
//

#import "MKRGCreatScannerProDeviceModel.h"

#import "MKMacroDefines.h"
#import "NSString+MKAdd.h"

@implementation MKRGCreatScannerProDeviceModel

- (NSString *)valid {
    self.macAddress = [self.macAddress stringByReplacingOccurrencesOfString:@":" withString:@""];
    if (![self.macAddress regularExpressions:isHexadecimal] || self.macAddress.length != 12) {
        return @"Mac error";
    }
    self.macAddress = [self.macAddress lowercaseString];
    
    if (!ValidStr(self.macName)) {
        return @"Mac name cannot be empty";
    }
    
    if (!ValidStr(self.publishTopic)) {
        return @"PublishTopic cannot be empty";
    }
    
    if (!ValidStr(self.subscribeTopic)) {
        return @"SubscribeTopic cannot be empty";
    }
    
    if (!ValidStr(self.lastWillTopic)) {
        return @"LastWillTopic cannot be empty";
    }
    
    return @"";
}

- (NSDictionary *)params {
    NSString *valid = [self valid];
    if (ValidStr(valid)) {
        return @{
            @"error":valid
        };
    }
    NSString *model = @"10";
    if (self.deviceType == 1) {
        //MK107
        model = @"20";
    }else if (self.deviceType == 2) {
        //MK110 Plus 01
        model = @"40";
    }
    return @{
        @"lastWill":self.lastWillTopic,
        @"mac":self.macAddress,
        @"macName":self.macName,
        @"model":model,
        @"publishTopic":self.publishTopic,
        @"subscribeTopic":self.subscribeTopic
    };
}

@end
