import GoogleMobileAds
import UIKit

/// 1 layout đã dựng: [root] là card (gắn vào NativeAdView), [fillsParent] = layout full cao theo cha.
struct BuiltNativeLayout {
  let root: UIView
  let parts: NativeAdParts
  let fillsParent: Bool
}

/// Bản iOS của 24 layout `res/layout/layout_native_*.xml` (Android).
///
/// Các layout được chia theo nhóm kích thước trong:
/// - `NativeAdSmallLayouts.swift`
/// - `NativeAdMediumLayouts.swift`
/// - `NativeAdFullLayouts.swift`
///
/// Tên layout phải trùng Dart (NativeLayout) và Android (NativeLayouts.kt). Thêm layout: thêm ở cả 3.
enum NativeAdLayouts {
  static let defaultName = "layout_native_ad_medium_horizontal"

  static func build(_ name: String?) -> BuiltNativeLayout {
    switch name?.trimmingCharacters(in: .whitespaces) ?? defaultName {
    case "layout_native_ad_medium_horizontal": return templateMediumHorizontal()
    case "layout_native_ad_medium": return templateMedium()
    case "layout_native_ad_full": return templateFull()
    case "layout_native_full_screen_meta_high": return fullScreenMetaHigh()
    case "layout_native_full_screen_meta_low": return fullScreenMetaLow()
    case "layout_native_medium_cta_right_bottom": return mediumCtaRight(ctaRowOnTop: false)
    case "layout_native_medium_cta_right_top": return mediumCtaRight(ctaRowOnTop: true)
    case "layout_native_medium_cta_top": return mediumCtaTop()
    case "layout_native_medium_left_cta_right": return mediumLeftCtaRight()
    case "layout_native_medium_meta_high_cta_bottom": return mediumMetaHighCtaBottom()
    case "layout_native_medium_meta_high_cta_top": return mediumMetaHighCtaTop()
    case "layout_native_medium_meta_high_left_cta_bottom": return mediaLeftCtaBottom(outline: false)
    case "layout_native_medium_meta_high_left_cta_right": return mediaLeftCtaRight(outline: false)
    case "layout_native_medium_meta_low_cta_bottom": return mediumMetaLowCtaBottom()
    case "layout_native_medium_meta_low_cta_top": return mediumMetaLowCtaTop()
    case "layout_native_medium_meta_low_left_cta_bottom": return mediaLeftCtaBottom(outline: true)
    case "layout_native_medium_meta_low_left_cta_right": return mediaLeftCtaRight(outline: true)
    case "layout_native_small_cta_bottom": return smallCtaBottom()
    case "layout_native_small_cta_right": return smallCtaRight()
    case "layout_native_small_cta_top": return smallCtaTop()
    case "layout_native_small_meta_high_cta_bottom": return smallMetaHighCtaBottom()
    case "layout_native_small_meta_high_cta_top": return smallMetaHighCtaTop()
    case "layout_native_small_meta_low_cta_bottom": return smallMetaLowCtaBottom()
    case "layout_native_small_meta_low_cta_top": return smallMetaLowCtaTop()
    default: return templateMediumHorizontal()
    }
  }

  // MARK: - Shared helpers

  static func s(_ value: CGFloat) -> CGFloat { AdDim.sdp(value) }

  static func taggedCard() -> UIView { AdUI.card(stroke: AdColor.stroke, radius: s(7)) }

  /// [icon 38 | headline 12 / body 9 x2]
  static func iconContent() -> (UIView, UILabel, UILabel, UIImageView) {
    let icon = AdUI.icon(s(38))
    let headline = AdUI.label(size: s(12), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let texts = AdUI.vstack([(headline, 0), (body, s(3))])
    return (AdUI.hstack([(icon, 0), (texts, s(12))], alignment: .top), headline, body, icon)
  }

  static func h16(_ view: UIView) -> UIView { AdUI.pad(view, left: s(16), right: s(16)) }

  /// small_cta_bottom: tag - content - CTA      small_cta_top: tag - CTA - content
  /// medium_cta_top:   tag - CTA - content - media 120
  static func tagged(ctaFirst: Bool, withMedia: Bool) -> BuiltNativeLayout {
    let card = taggedCard()
    let (content, headline, body, icon) = iconContent()
    let cta = AdUI.cta(.gradient, textSize: s(13))
    let media = withMedia ? AdUI.media(height: s(120)) : nil

    var items: [(UIView, CGFloat)] = [(AdUI.leading(AdUI.cornerTag()), 0)]
    if ctaFirst {
      items += [(h16(cta), s(2)), (h16(content), s(10))]
    } else {
      items += [(h16(content), s(2)), (h16(cta), s(10))]
    }
    if let media { items.append((h16(media), s(10))) }
    AdUI.fill(card, with: AdUI.vstack(items), insets: UIEdgeInsets(top: 0, left: 0, bottom: s(12), right: 0))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: false)
  }

  // MARK: - Meta high / low (padding 18 x 12, chữ "Sponsored")

  enum MetaPart { case content, media, cta }
  /// meta_high: body nằm trong khối content, CTA gradient full ngang.
  /// meta_low: body nằm cạnh CTA viền rộng 80.
  enum MetaBody { case inContent, besideCta }

  /// [icon 38 | headline 11 / Sponsored / (body 10 x2)]
  private static func metaContent(withBody: Bool) -> (UIView, UILabel, UILabel, UIImageView) {
    let icon = AdUI.icon(s(38))
    let headline = AdUI.label(size: s(11), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(10), color: AdColor.desc, fixedLines: 2)
    var items: [(UIView, CGFloat)] = [(headline, 0), (AdUI.sponsored(), s(3))]
    if withBody { items.append((body, s(3))) }
    let texts = AdUI.vstack(items)
    return (AdUI.hstack([(icon, 0), (texts, s(12))], alignment: .top), headline, body, icon)
  }

  static func meta(order: [MetaPart], body bodyPlacement: MetaBody) -> BuiltNativeLayout {
    let card = taggedCard()
    let (content, headline, body, icon) = metaContent(withBody: bodyPlacement == .inContent)
    let hasMedia = order.contains(.media)
    let media = hasMedia ? AdUI.media(height: s(120)) : nil

    let cta: AdCtaButton
    let ctaBlock: UIView
    switch bodyPlacement {
    case .inContent:
      cta = AdUI.cta(.gradient, textSize: s(11))
      ctaBlock = cta
    case .besideCta:
      cta = AdUI.cta(.outline, textSize: s(11), width: s(80))
      ctaBlock = AdUI.hstack([(body, 0), (cta, s(12))])
    }

    let items: [(UIView, CGFloat)] = order.enumerated().map { index, part in
      let spacing = index == 0 ? 0 : s(10)
      switch part {
      case .content: return (content, spacing)
      case .media: return (media!, spacing)
      case .cta: return (ctaBlock, spacing)
      }
    }
    AdUI.fill(card, with: AdUI.vstack(items), insets: UIEdgeInsets(top: s(12), left: s(18), bottom: s(12), right: s(18)))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: false)
  }
}
