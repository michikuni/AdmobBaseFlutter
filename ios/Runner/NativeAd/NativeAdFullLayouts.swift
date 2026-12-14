import GoogleMobileAds
import UIKit

/// Nhóm layout Native Ad kích thước Full Screen (`fillsParent = true`).
extension NativeAdLayouts {
  /// Cao theo cha, padding 10: media (chiếm phần còn lại) - [icon 37 | badge + headline 13 / body 11] - CTA 40
  static func templateFull() -> BuiltNativeLayout {
    let card = AdUI.card()
    let media = AdUI.media()
    media.setContentHuggingPriority(.defaultLow - 1, for: .vertical)
    media.setContentCompressionResistancePriority(.defaultLow - 1, for: .vertical)
    let icon = AdUI.icon(s(37))
    let headline = AdUI.label(size: s(13), color: AdColor.templateTitle, bold: true)
    let body = AdUI.label(size: s(11), color: AdColor.templateDesc, maxLines: 2)
    let cta = AdUI.cta(.solid(AdColor.templateCta), textSize: s(13), height: s(40), radius: s(8))

    let titleRow = AdUI.hstack([(AdUI.templateBadge(), 0), (headline, s(5))])
    let texts = AdUI.vstack([(titleRow, 0), (body, s(2))])
    let header = AdUI.hstack([(icon, 0), (texts, s(8))])
    let stack = AdUI.vstack([(media, 0), (header, s(10)), (cta, s(10))])
    AdUI.fill(card, with: stack, insets: UIEdgeInsets(top: s(10), left: s(10), bottom: s(10), right: s(10)))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: true)
  }

  /// [icon 38 | headline 13 / body 10 x2]
  private static func fullScreenContent() -> (UIView, UILabel, UILabel, UIImageView) {
    let icon = AdUI.icon(s(38))
    let headline = AdUI.label(size: s(13), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(10), color: AdColor.desc, fixedLines: 2)
    let texts = AdUI.vstack([(headline, 0), (body, s(4))])
    return (AdUI.hstack([(icon, 0), (texts, s(12))], alignment: .top), headline, body, icon)
  }

  private static func fullScreenBase() -> (UIView, MediaView, UILabel) {
    let root = AdUI.card()
    let media = AdUI.media()
    AdUI.fill(root, with: media)
    let sponsored = AdUI.sponsored()
    root.addSubview(sponsored)
    sponsored.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      sponsored.topAnchor.constraint(equalTo: root.safeAreaLayoutGuide.topAnchor, constant: s(28)),
      sponsored.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: s(18)),
    ])
    return (root, media, sponsored)
  }

  /// Sponsored góc trên - nội dung ngay trên CTA gradient h40 ở đáy
  static func fullScreenMetaHigh() -> BuiltNativeLayout {
    let (root, media, _) = fullScreenBase()
    let (content, headline, body, icon) = fullScreenContent()
    let cta = AdUI.cta(.gradient, textSize: s(13), height: s(40))
    [content, cta].forEach {
      root.addSubview($0)
      $0.translatesAutoresizingMaskIntoConstraints = false
    }
    NSLayoutConstraint.activate([
      cta.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: s(18)),
      cta.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -s(18)),
      cta.bottomAnchor.constraint(equalTo: root.safeAreaLayoutGuide.bottomAnchor, constant: -s(16)),
      content.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: s(18)),
      content.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -s(18)),
      content.bottomAnchor.constraint(equalTo: cta.topAnchor, constant: -s(16)),
    ])
    return BuiltNativeLayout(
      root: root, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: true)
  }

  /// Sponsored - nội dung ngay dưới - đáy: [CTA viền | Next gradient] (Next chỉ để trang trí như bản Android)
  static func fullScreenMetaLow() -> BuiltNativeLayout {
    let (root, media, sponsored) = fullScreenBase()
    let (content, headline, body, icon) = fullScreenContent()
    let cta = AdUI.cta(.outline, textSize: s(13), height: s(40))
    let next = AdUI.cta(.gradient, textSize: s(13), height: s(40))
    next.setTitle("Next", for: .normal)
    let buttons = AdUI.hstack([(cta, 0), (next, s(12))], alignment: .fill)
    buttons.distribution = .fillEqually
    buttons.spacing = s(12)
    [content, buttons].forEach {
      root.addSubview($0)
      $0.translatesAutoresizingMaskIntoConstraints = false
    }
    NSLayoutConstraint.activate([
      content.topAnchor.constraint(equalTo: sponsored.bottomAnchor, constant: s(16)),
      content.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: s(18)),
      content.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -s(18)),
      buttons.leadingAnchor.constraint(equalTo: root.leadingAnchor, constant: s(18)),
      buttons.trailingAnchor.constraint(equalTo: root.trailingAnchor, constant: -s(18)),
      buttons.bottomAnchor.constraint(equalTo: root.safeAreaLayoutGuide.bottomAnchor, constant: -s(28)),
    ])
    return BuiltNativeLayout(
      root: root, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: true)
  }
}
