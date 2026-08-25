Pod::Spec.new do |s|
  s.name             = 'MKRemoteGateway'
  s.version          = '0.0.2'
  s.summary          = 'A short description of MKRemoteGateway.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/MKScannerPro/MKScannerPro_Remote_Gateway_iOS'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'aadyx2007@163.com' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/MKScannerPro/MKScannerPro_Remote_Gateway_iOS.git', :tag => s.version.to_s }
  s.ios.deployment_target = '18.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKRemoteGateway' => ['MKRemoteGateway/Assets/*.png']
  }
  
  # ========== 公共依赖 ==========
  s.dependency 'MLInputDodger'
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKRemoteGateway/Functions'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'CTMediator'
  end
  
  # ========== DeviceModel 层 ==========
  s.subspec 'DeviceModel' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/DeviceModel/**/*.{h,m}'
    ss.dependency 'MKRemoteGateway/SDK'
  end
  
  # ========== Expand 层 ==========
  s.subspec 'Expand' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/Expand/**/*.{h,m}'
    ss.dependency 'MKRemoteGateway/SDK'
    ss.dependency 'MKRemoteGateway/DeviceModel'
    ss.dependency 'FMDB'
    ss.dependency 'libxlsxwriter'
    ss.dependency 'SSZipArchive'
  end
  
  # ========== SDK 层（保留 BLE 和 MQTT 子模块）==========
  s.subspec 'SDK' do |ss|
    
    ss.subspec 'BLE' do |sss|
      sss.source_files = 'MKRemoteGateway/Classes/SDK/BLE/**/*.{h,m}'
      sss.dependency 'MKBaseBleModule'
    end
    
    ss.subspec 'MQTT' do |sss|
      sss.source_files = 'MKRemoteGateway/Classes/SDK/MQTT/**/*.{h,m}'
      sss.dependency 'MKBaseMQTTModule'
    end
    
  end
  
  # ========== 登录管理 ==========
  s.subspec 'LoginManager' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/LoginManager/**/*.{h,m}'
    ss.dependency 'MKIotCloudManager'
  end
  
  # ========== 完整功能层（包含所有页面）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKRemoteGateway/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKRemoteGateway/SDK'
    ss.dependency 'MKRemoteGateway/Expand'
    ss.dependency 'MKRemoteGateway/CTMediator'
    ss.dependency 'MKRemoteGateway/DeviceModel'
    ss.dependency 'MKRemoteGateway/LoginManager'
  end
  
end
