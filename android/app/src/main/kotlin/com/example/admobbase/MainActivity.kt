package com.example.admobbase

import com.example.admobbase.ads.AdmobNativeAdFactory
import com.example.admobbase.ads.NativeAdSizerChannel
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // 1 factory cho cả 24 layout: Dart truyền tên layout qua customOptions["layout"]
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            AdmobNativeAdFactory.FACTORY_ID,
            AdmobNativeAdFactory(this),
        )
        NativeAdSizerChannel.register(flutterEngine, this)
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, AdmobNativeAdFactory.FACTORY_ID)
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
