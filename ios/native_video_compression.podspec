#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint native_video_compression.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'native_video_compression'
  s.version          = '0.0.1'
  s.summary          = 'Native hardware video compression (Media3 / AVFoundation).'
  s.description      = <<-DESC
Native hardware video compression with trim, scale, metadata-based skip,
progress and cancellation. Drop-in, off-main-thread. iOS uses AVFoundation
(AVAssetExportSession).
                       DESC
  s.homepage         = 'https://github.com/Mujjafar-07/native_video_compression'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Mujjafar Momin' => '133499076+Mujjafar-Momin@users.noreply.github.com' }
  s.source           = { :git => 'https://github.com/Mujjafar-07/native_video_compression.git', :tag => s.version.to_s }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'native_video_compression_privacy' => ['Resources/PrivacyInfo.xcprivacy']}
end
