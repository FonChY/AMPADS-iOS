Pod::Spec.new do |s|
  s.name             = 'AMPADS'
  # TODO: 确认最终发布的版本号与 GitHub Tag 一致
  s.version          = '1.0.0'
  s.summary          = 'Internal binary pod bundling AMPADS and channel ad SDK xcframeworks.'
  s.description      = <<-DESC
    私有仓库 + GitHub Release 方式分发的 AMPADS 聚合广告 SDK 及其渠道依赖
    （ASNP / BZ / FG / GDT / GM / KS / PTG / UBiX 与 BUTTSDKFramework）。
    主工程仓库不再直接提交大体积二进制文件。
  DESC

  # TODO: 确认最终仓库地址
  s.homepage         = 'https://github.com/FonChY/AMPADS-iOS'
  s.license          = { :type => 'Commercial', :text => 'Third-party ad SDK binaries; for internal project use only.' }
  s.author           = { 'fang' => 'fangchunyang1016@163.com' }

  # TODO: 确认最终仓库名、Release Tag 及附件文件名
  # 说明：若为 GitHub Private 仓库 Release，下载认证流程（如 Token / API 方式）
  # 尚需在实际 pod install 环境中端到端验证；也可改用对象存储（OSS/COS）直链或签名链接。
  s.source           = {
    :http => "https://github.com/FonChY/AMPADS-iOS/releases/download/v#{s.version}/AMPADS-#{s.version}.zip",
    :type => 'zip'
  }

  s.ios.deployment_target = '15.0'
  s.requires_arc          = true
  s.static_framework      = true

  # TTSDKFramework 辅助源码与头文件（与当前主工程 PBXBuildFile 保持一致）
  s.source_files = [
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKFramework.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKFramework_Dummy.m',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKCore/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKCore/Classes/Sources/*.m',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLiveBase/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLivePlayerLite/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKPlayerCoreLiveLite/Classes/Headers/*.h'
  ]

  s.public_header_files = [
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKFramework.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKCore/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLiveBase/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLivePlayerLite/Classes/Headers/*.h',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKPlayerCoreLiveLite/Classes/Headers/*.h'
  ]

  # 全部 34 个 xcframework（20 个静态库 + 14 个动态库）
  # CocoaPods 会自动将动态 xcframework 写入 [CP] Embed Pods Frameworks。
  s.vendored_frameworks = [
    # Core
    'AMPADS/AdScopeFoundation.xcframework',
    'AMPADS/AMPSAdSDK.xcframework',

    # ASNP
    'AMPADS/ASNP/AMPSASNPAdapter.xcframework',
    'AMPADS/ASNP/ASNPAdSDK.xcframework',

    # BZ
    'AMPADS/BZ/AMPSBZAdapter.xcframework',
    'AMPADS/BZ/BeiZiSDK.xcframework',

    # FG
    'AMPADS/FG/AMPSFGAdapter.xcframework',
    'AMPADS/FG/BTartSDK.xcframework',

    # GDT (GDTMobSDK / Tquic 为动态库)
    'AMPADS/GDT/AMPSGDTAdapter.xcframework',
    'AMPADS/GDT/GDTMobSDK.xcframework',
    'AMPADS/GDT/Tquic.xcframework',

    # GM / CSJ / BUTTSDKFramework (11 个 TTSDK/Volc/TTFFmpeg 为动态库)
    'AMPADS/GM/AMPSGMAdapter.xcframework',
    'AMPADS/GM/BUAdLive.xcframework',
    'AMPADS/GM/BUAdSDK.xcframework',
    'AMPADS/GM/BUAdTestMeasurement.xcframework',
    'AMPADS/GM/CSJMediation.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKCore/TTSDKCore.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLiveBase/TTSDKLiveBase.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLivePlayerLite/TTSDKLivePlayerLite.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLivePullVolcLog/TTSDKLivePullVolcLog.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKPlayerCoreLiveLite/TTSDKPlayerCoreLiveLite.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKReachability/TTSDKReachability.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKStrategyLite/TTSDKStrategyLite.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKTTFFmpegLiveLite/TTFFmpeg.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKTTFFmpegLiveLite/TTSDKTTFFmpegLiveLite.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKVolcLog/TTSDKVolcLog.xcframework',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKVolcLog/VolcBaseLog.xcframework',

    # KS (KSAdSDK 为动态库)
    'AMPADS/KS/AMPSKSAdapter.xcframework',
    'AMPADS/KS/KSAdSDK.xcframework',

    # PTG
    'AMPADS/PTG/AMPSPTGAdapter.xcframework',
    'AMPADS/PTG/BEZAdSDK/BEZAdSDK.xcframework',

    # UBiX
    'AMPADS/UBiX/AMPSUBIXAdapter.xcframework',
    'AMPADS/UBiX/UbiXAdSDK.xcframework',
    'AMPADS/UBiX/UbiXDaq.xcframework'
  ]

  # 资源文件（4 个 bundle + 1 个 metallib，与当前主工程 Resources 保持一致）
  s.resources = [
    'AMPADS/GM/BUAdTestMeasurement.bundle',
    'AMPADS/GM/CSJAdSDK.bundle',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKLiveBase/Resources/VeLive.bundle',
    'AMPADS/GM/BUTTSDKFramework/TTSDKFramework/TTSDKPlayerCoreLiveLite/Resources/ttplayer.metallib',
    'AMPADS/PTG/BEZAdSDK/BEZAdSDK.bundle'
  ]

  # 注意：如主工程本身未全局链接部分系统库，可在此补充 s.frameworks / s.libraries
  # 并通过真机/模拟器编译验证。
end
