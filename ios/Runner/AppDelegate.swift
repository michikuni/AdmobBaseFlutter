import Flutter
import UIKit
import google_mobile_ads

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)

    // 1 factory cho cả 24 layout native: Dart truyền tên layout qua customOptions["layout"]
    FLTGoogleMobileAdsPlugin.registerNativeAdFactory(
      engineBridge.pluginRegistry,
      factoryId: AdmobNativeAdFactory.factoryId,
      nativeAdFactory: AdmobNativeAdFactory()
    )
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AdmobBaseNativeAdSizer") {
      NativeAdSizerChannel.register(messenger: registrar.messenger())
    }
  }
}
