import Flutter
import GoogleMobileAds
import UIKit
import google_mobile_ads

/// Factory native duy nhất cho mọi layout (bản iOS của AdmobNativeAdFactory.kt).
/// Dart tạo NativeAd với `factoryId = "admobBaseNative"` + `customOptions = {"layout": "<tên>"}`.
final class AdmobNativeAdFactory: NSObject, FLTNativeAdFactory {
  static let factoryId = "admobBaseNative"
  static let optionLayout = "layout"

  func createNativeAd(_ nativeAd: NativeAd, customOptions: [AnyHashable: Any]? = nil) -> NativeAdView? {
    let built = NativeAdLayouts.build(customOptions?[Self.optionLayout] as? String)
    let adView = NativeAdView()
    attach(built, to: adView)
    bind(nativeAd, parts: built.parts, to: adView)
    return adView
  }

  /// Layout wrap_content bám mép trên (ô Flutter có thể cao hơn 1 chút); layout full phủ kín.
  static func pin(_ built: BuiltNativeLayout, in container: UIView) {
    let root = built.root
    container.addSubview(root)
    root.translatesAutoresizingMaskIntoConstraints = false
    var constraints = [
      root.topAnchor.constraint(equalTo: container.topAnchor),
      root.leadingAnchor.constraint(equalTo: container.leadingAnchor),
      root.trailingAnchor.constraint(equalTo: container.trailingAnchor),
    ]
    constraints.append(
      built.fillsParent
        ? root.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        : root.bottomAnchor.constraint(lessThanOrEqualTo: container.bottomAnchor))
    NSLayoutConstraint.activate(constraints)
  }

  private func attach(_ built: BuiltNativeLayout, to adView: NativeAdView) {
    Self.pin(built, in: adView)
  }

  private func bind(_ nativeAd: NativeAd, parts: NativeAdParts, to adView: NativeAdView) {
    adView.headlineView = parts.headline
    adView.bodyView = parts.body
    adView.callToActionView = parts.cta
    adView.iconView = parts.icon
    adView.mediaView = parts.media

    parts.headline.text = nativeAd.headline
    parts.media?.mediaContent = nativeAd.mediaContent

    // Android INVISIBLE = giữ chỗ -> alpha 0 thay vì isHidden (isHidden làm stack co lại)
    if let body = nativeAd.body, !body.isEmpty {
      parts.body.text = body
      parts.body.alpha = 1
    } else {
      parts.body.alpha = 0
    }

    if let icon = nativeAd.icon?.image {
      parts.icon?.image = icon
      parts.icon?.isHidden = false
    } else {
      parts.icon?.isHidden = true  // Android GONE
    }

    if let cta = nativeAd.callToAction, !cta.isEmpty {
      parts.cta.setTitle(cta, for: .normal)
      parts.cta.alpha = 1
    } else {
      parts.cta.alpha = 0
    }

    // Bắt buộc gán cuối cùng, sau khi đã gắn đủ asset view
    adView.nativeAd = nativeAd
  }
}

/// Bản iOS của NativeAdSizerChannel.kt: dựng layout với text giả rồi đo chiều cao (pt) ở đúng
/// bề rộng Flutter cấp, để Dart giữ chỗ + skeleton bằng ad thật.
enum NativeAdSizerChannel {
  private static let channelName = "admob_base/native_ad_sizer"
  private static let sampleHeadline = "Headline Headline Headline Headline Headline Headline"
  private static let sampleBody = String(repeating: "Body text body text body text ", count: 6)

  static func register(messenger: FlutterBinaryMessenger) {
    let channel = FlutterMethodChannel(name: channelName, binaryMessenger: messenger)
    channel.setMethodCallHandler { call, result in
      guard call.method == "measure", let args = call.arguments as? [String: Any] else {
        result(FlutterMethodNotImplemented)
        return
      }
      let width = (args["width"] as? NSNumber)?.doubleValue ?? 0
      result(measure(layout: args["layout"] as? String, width: CGFloat(width)))
    }
  }

  private static func measure(layout: String?, width: CGFloat) -> Double {
    let built = NativeAdLayouts.build(layout)
    built.parts.headline.text = sampleHeadline
    built.parts.body.text = sampleBody
    built.parts.cta.setTitle("Install", for: .normal)
    let root = built.root
    root.translatesAutoresizingMaskIntoConstraints = false
    let widthConstraint = root.widthAnchor.constraint(equalToConstant: width)
    widthConstraint.isActive = true
    let size = root.systemLayoutSizeFitting(
      CGSize(width: width, height: UIView.layoutFittingCompressedSize.height),
      withHorizontalFittingPriority: .required,
      verticalFittingPriority: .fittingSizeLevel
    )
    return Double(ceil(size.height))
  }
}
