import GoogleMobileAds
import UIKit

/// Nhóm layout Native Ad kích thước Small (không có MediaView).
extension NativeAdLayouts {
  static func smallCtaBottom() -> BuiltNativeLayout {
    tagged(ctaFirst: false, withMedia: false)
  }

  static func smallCtaTop() -> BuiltNativeLayout {
    tagged(ctaFirst: true, withMedia: false)
  }

  /// Tag đè góc trái trên; hàng: [icon 24 | headline 12 / body 9 x2] - CTA 70 bên phải
  static func smallCtaRight() -> BuiltNativeLayout {
    let card = taggedCard()
    let icon = AdUI.icon(s(24))
    let headline = AdUI.label(size: s(12), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let cta = AdUI.cta(.gradient, textSize: s(11), width: s(70))

    let texts = AdUI.vstack([(headline, 0), (body, s(3))])
    let content = AdUI.hstack([(icon, 0), (texts, s(8))])
    let row = AdUI.hstack([(AdUI.pad(content, top: s(10), left: s(12), bottom: s(10), right: s(8)), 0), (cta, 0)])
    AdUI.fill(card, with: row, insets: UIEdgeInsets(top: 0, left: 0, bottom: 0, right: s(12)))

    let tag = AdUI.cornerTag()
    card.addSubview(tag)
    tag.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      tag.topAnchor.constraint(equalTo: card.topAnchor),
      tag.leadingAnchor.constraint(equalTo: card.leadingAnchor),
    ])
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: nil),
      fillsParent: false)
  }

  static func smallMetaHighCtaBottom() -> BuiltNativeLayout {
    meta(order: [.content, .cta], body: .inContent)
  }

  static func smallMetaHighCtaTop() -> BuiltNativeLayout {
    meta(order: [.cta, .content], body: .inContent)
  }

  static func smallMetaLowCtaBottom() -> BuiltNativeLayout {
    meta(order: [.content, .cta], body: .besideCta)
  }

  static func smallMetaLowCtaTop() -> BuiltNativeLayout {
    meta(order: [.cta, .content], body: .besideCta)
  }
}
