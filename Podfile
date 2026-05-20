# Uncomment the next line to define a global platform for your project
 platform :ios, '13.0'

def common_pods
    use_frameworks! :linkage => :static
    pod 'Alamofire'
    pod 'Kingfisher'
    pod 'KingfisherWebP'
    pod 'SKPhotoBrowser'
    pod 'SnapKit'
    pod 'ReachabilitySwift'
    pod 'CocoaAsyncSocket'
    pod 'FMDB'
    pod 'Cache'
    pod 'HXPhotoPicker'
    pod 'MJRefresh'
end

target 'SwiftApp' do
  # Comment the next line if you don't want to use dynamic frameworks
  common_pods

  # Pods for SwiftApp

end

target 'SwiftAppDev' do
  # Comment the next line if you don't want to use dynamic frameworks
  common_pods

  # Pods for SwiftAppDev

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['SWIFT_VERSION'] = '5.0'
    end
  end
end
