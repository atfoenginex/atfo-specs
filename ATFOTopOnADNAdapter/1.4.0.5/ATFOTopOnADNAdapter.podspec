Pod::Spec.new do |s|
  s.name         = 'ATFOTopOnADNAdapter'
  s.version      = '1.4.0.5'
  s.summary      = 'Open Ad TopOn Custom Ad Platform Adapter'
  s.homepage     = 'https://cxwlad.com/'
  s.license      = {
    :type => 'Copyright',
    :text => <<-LICENSE
              © 2025-2026 cxwl. All rights reserved.
    LICENSE
  }
  s.ios.deployment_target = '13.0'
  s.swift_version = '6.0'
  s.authors      = { 'cxwl' => 'datu@cxwl.com' }
  s.source       = { :http => 'https://maven.cxwlad.com/repository/atfo-sdk-static/Public/SDK/1.4.0.5/ATFOTopOnADNAdapter.zip' }

  s.dependency 'ATFOpenAdSDK', '~> 1.4.0'
  s.dependency 'TPNiOS', '>= 6.4.96', '< 7.0'

  s.vendored_frameworks = 'ATFOTopOnADNAdapter.xcframework'
  s.requires_arc = true
  s.static_framework = true
  s.libraries = 'bz2'
  s.xcconfig   =  { 'OTHER_LDFLAGS' => '-lObjC' }
  s.pod_target_xcconfig = {
    'OTHER_SWIFT_FLAGS' => '-Xcc -Wno-error=non-modular-include-in-framework-module',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES'
  }
end
