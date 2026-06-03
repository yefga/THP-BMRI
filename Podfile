platform :ios, '13.0'
use_frameworks!
inhibit_all_warnings!

target 'THP-BMRI' do
  # Networking
  pod 'Alamofire', '~> 5.9'
  # Auto Layout
  pod 'SnapKit', '~> 5.7'
  # Local cache
  pod 'RealmSwift', '~> 10.54'

  # Debugging (simulator only, wired up behind #if DEBUG)
  pod 'netfox', '~> 1.21', :configurations => ['Debug']
  pod 'FLEX', '~> 5.22', :configurations => ['Debug']

  target 'THP-BMRITests' do
    inherit! :search_paths
    pod 'Quick', '~> 7.6'
    pod 'Nimble', '~> 13.7'
  end
end

post_install do |installer|
  installer.pods_project.targets.each do |t|
    t.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '13.0'
      config.build_settings['EXPANDED_CODE_SIGN_IDENTITY'] = ''
      config.build_settings['CODE_SIGNING_REQUIRED'] = 'NO'
      config.build_settings['CODE_SIGNING_ALLOWED'] = 'NO'
    end
  end
end
