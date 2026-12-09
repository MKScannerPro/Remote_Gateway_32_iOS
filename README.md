# RemoteGateway iOS Software Development Kit Guide

* This SDK only support devices based on RemoteGateway.

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.For ease of understanding, let’s take a look at the related classes and the relationships between them.

`MKRGCentralManager`：global manager, check system’s bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKRGInterface`: When the device is successfully connected, the device data can be read through the interface in `MKRGInterface `;

`MKRGInterface+MKRGConfig`: When the device is successfully connected, you can configure the device data through the interface in `MKRGInterface + MKRGConfig `;


## Scanning Stage

in this stage, `MKRGCentralManager` will scan and analyze the advertisement data of RemoteGateway devices.

```
[MKRGCentralManager shared].delegate = self;

- (void)mk_rg_receiveDevice:(NSDictionary *)deviceModel;
```


## Connection Stage

The device needs a password to connect, and the password is 6-10 characters long.

1.Enter the password to connect, then call the following method to connect:
`connectPeripheral:password:sucBlock:failedBlock:`


# Get Started

### Development environment:

* Xcode9+， due to the DFU and Zip Framework based on Swift4.0, so please use Xcode9 or high version to develop;
* iOS14, we limit the minimum iOS system version to 18.0；

### Import to Project

Swift Package Manager

MKRemoteGateway is available through Swift Package Manager. To install it, simply add the following line to your Package.swift dependencies:

```swift
.package(url: "https://github.com/MKScannerPro/Remote_Gateway_32_iOS.git", from: "0.0.1")
```

Or add it via Xcode: File → Add Packages... and enter the repository URL.

Then import the SDK header:

```objc
#import <MKRemoteGateway/MKRGBLESDK.h>
```

## Start Developing

### Get sharedInstance of Manager

First of all, the developer should get the sharedInstance of Manager:

```
MKRGCentralManager *manager = [MKRGCentralManager shared];
```

#### 1.Start scanning task to find devices around you,please follow the steps below:

* 1.Set the scan delegate and complete the related delegate methods.

```
manager.delegate = self;
```

* 2.you can start the scanning task in this way:

```
[manager startScan];
```

* 3.at the sometime, you can stop the scanning task in this way:

```
[manager stopScan];
```

#### 2.Connect to device

The `MKRGCentralManager ` contains the method of connecting the device.

```
/// Connect device function
/// @param peripheral peripheral
/// @param password Device connection password,6-10 characters long ascii code
/// @param sucBlock Success callback
/// @param failedBlock Failure callback
- (void)connectPeripheral:(nonnull CBPeripheral *)peripheral
                 password:(nonnull NSString *)password
                 sucBlock:(void (^)(CBPeripheral *peripheral))sucBlock
              failedBlock:(void (^)(NSError *error))failedBlock;
```

#### 3.Get State

Through the manager, you can get the current Bluetooth status of the mobile phone, and the connection status of the device. If you want to monitor the changes of these two states, you can register the following notifications to achieve:

* When the Bluetooth status of the mobile phone changes，<font color=#FF0000 face="黑体">`mk_rg_centralManagerStateChangedNotification`</font> will be posted.You can get status in this way:

```
[[MKRGCentralManager shared] centralStatus];
```

* When the device connection status changes， <font color=#FF0000 face="黑体"> `mk_rg_peripheralConnectStateChangedNotification` </font> will be posted.You can get the status in this way:

```
[MKRGCentralManager shared].connectStatus;
```

#### 4.Monitoring device disconnect reason.

Register for <font color=#FF0000 face="黑体"> `mk_rg_deviceDisconnectTypeNotification` </font> notifications to monitor data.

```
[[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(disconnectTypeNotification:)
                                                 name:@"mk_rg_deviceDisconnectTypeNotification"
                                               object:nil];
```

```
- (void)disconnectTypeNotification:(NSNotification *)note {
    NSString *type = note.userInfo[@"type"];
    //0x01(no password within one minute)、0x02(no data communication for ten consecutive minutes)
}
```

#### 5.MQTT

If the gateway has been configured to connect to an MQTT broker, the device can also be configured over MQTT. The SDK provides the following MQTT interface:

`MKRGMQTTInterface`

The interfaces in it are used to configure parameters such as network settings, MQTT settings, OTA and device reset.

# Change log

* 20250507 first version;
