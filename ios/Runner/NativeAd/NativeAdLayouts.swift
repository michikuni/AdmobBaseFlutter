import GoogleMobileAds
import UIKit

/// 1 layout đã dựng: [root] là card (gắn vào NativeAdView), [fillsParent] = layout full cao theo cha.
struct BuiltNativeLayout {
  let root: UIView
  let parts: NativeAdParts
  let fillsParent: Bool
}

/// Bản iOS của 24 layout `res/layout/layout_native_*.xml` (Android). Mỗi hàm ghi chú cấu trúc XML
/// gốc; số đo dùng sdp/ssp y như Android (AdDim.sdp).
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
    case "layout_native_medium_cta_top": return tagged(ctaFirst: true, withMedia: true)
    case "layout_native_medium_left_cta_right": return mediumLeftCtaRight()
    case "layout_native_medium_meta_high_cta_bottom": return meta(order: [.content, .media, .cta], body: .inContent)
    case "layout_native_medium_meta_high_cta_top": return meta(order: [.cta, .content, .media], body: .inContent)
    case "layout_native_medium_meta_high_left_cta_bottom": return mediaLeftCtaBottom(outline: false)
    case "layout_native_medium_meta_high_left_cta_right": return mediaLeftCtaRight(outline: false)
    case "layout_native_medium_meta_low_cta_bottom": return meta(order: [.content, .media, .cta], body: .besideCta)
    case "layout_native_medium_meta_low_cta_top": return meta(order: [.cta, .media, .content], body: .besideCta)
    case "layout_native_medium_meta_low_left_cta_bottom": return mediaLeftCtaBottom(outline: true)
    case "layout_native_medium_meta_low_left_cta_right": return mediaLeftCtaRight(outline: true)
    case "layout_native_small_cta_bottom": return tagged(ctaFirst: false, withMedia: false)
    case "layout_native_small_cta_right": return smallCtaRight()
    case "layout_native_small_cta_top": return tagged(ctaFirst: true, withMedia: false)
    case "layout_native_small_meta_high_cta_bottom": return meta(order: [.content, .cta], body: .inContent)
    case "layout_native_small_meta_high_cta_top": return meta(order: [.cta, .content], body: .inContent)
    case "layout_native_small_meta_low_cta_bottom": return meta(order: [.content, .cta], body: .besideCta)
    case "layout_native_small_meta_low_cta_top": return meta(order: [.cta, .content], body: .besideCta)
    default: return templateMediumHorizontal()
    }
  }

  private static func s(_ value: CGFloat) -> CGFloat { AdDim.sdp(value) }

  // MARK: - Template (layout_native_ad_*): badge vàng, CTA nền đặc bo 8

  /// LinearLayout dọc padding 10: [icon 37 | (badge + headline 12) / body 10] - media 133 - CTA 38
  private static func templateMedium() -> BuiltNativeLayout {
    let card = AdUI.card(stroke: AdColor.templateStroke, radius: s(10))
    let icon = AdUI.icon(s(37))
    let headline = AdUI.label(size: s(12), color: AdColor.templateTitle, bold: true)
    let body = AdUI.label(size: s(10), color: AdColor.templateDesc, maxLines: 2)
    let media = AdUI.media(height: s(133))
    let cta = AdUI.cta(.solid(AdColor.templateCta), textSize: s(12), height: s(38), radius: s(8))

    let titleRow = AdUI.hstack([(AdUI.templateBadge(), 0), (headline, s(5))])
    let texts = AdUI.vstack([(titleRow, 0), (body, s(2))])
    let header = AdUI.hstack([(icon, 0), (texts, s(8))])
    let stack = AdUI.vstack([(header, 0), (media, s(8)), (cta, s(8))])
    AdUI.fill(card, with: stack, insets: UIEdgeInsets(top: s(10), left: s(10), bottom: s(10), right: s(10)))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: false)
  }

  /// Padding 10: hàng cao 120 [media 120 | (icon 33 + badge/headline 13 x2) / body 10 x4] - CTA 38
  private static func templateMediumHorizontal() -> BuiltNativeLayout {
    let card = AdUI.card(stroke: AdColor.templateStroke, radius: s(10))
    let media = AdUI.media(width: s(120))
    let icon = AdUI.icon(s(33))
    let headline = AdUI.label(size: s(13), color: AdColor.templateTitle, bold: true, maxLines: 2)
    let body = AdUI.label(size: s(10), color: AdColor.templateDesc, maxLines: 4)
    let cta = AdUI.cta(.solid(AdColor.templateCta), textSize: s(12), height: s(38), radius: s(8))

    let titleColumn = AdUI.vstack([(AdUI.leading(AdUI.templateBadge()), 0), (headline, s(3))])
    let header = AdUI.hstack([(icon, 0), (titleColumn, s(7))])
    let right = AdUI.vstack([(header, 0), (AdUI.topAligned(body), s(5))])
    let top = AdUI.hstack([(media, 0), (right, s(10))], alignment: .fill)
    AdUI.fix(top, height: s(120))
    let stack = AdUI.vstack([(top, 0), (cta, s(8))])
    AdUI.fill(card, with: stack, insets: UIEdgeInsets(top: s(10), left: s(10), bottom: s(10), right: s(10)))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: false)
  }

  /// Cao theo cha, padding 10: media (chiếm phần còn lại) - [icon 37 | badge + headline 13 / body 11] - CTA 40
  private static func templateFull() -> BuiltNativeLayout {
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

  // MARK: - Full screen: media phủ cả màn, chữ + CTA đè lên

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
  private static func fullScreenMetaHigh() -> BuiltNativeLayout {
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
  private static func fullScreenMetaLow() -> BuiltNativeLayout {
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

  // MARK: - Small / medium có tag "Ad" ở góc

  private static func taggedCard() -> UIView { AdUI.card(stroke: AdColor.stroke, radius: s(7)) }

  /// [icon 38 | headline 12 / body 9 x2]
  private static func iconContent() -> (UIView, UILabel, UILabel, UIImageView) {
    let icon = AdUI.icon(s(38))
    let headline = AdUI.label(size: s(12), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let texts = AdUI.vstack([(headline, 0), (body, s(3))])
    return (AdUI.hstack([(icon, 0), (texts, s(12))], alignment: .top), headline, body, icon)
  }

  private static func h16(_ view: UIView) -> UIView { AdUI.pad(view, left: s(16), right: s(16)) }

  /// small_cta_bottom: tag - content - CTA      small_cta_top: tag - CTA - content
  /// medium_cta_top:   tag - CTA - content - media 120
  private static func tagged(ctaFirst: Bool, withMedia: Bool) -> BuiltNativeLayout {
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

  /// right_bottom: tag - headline 11 - media 120 - [icon 26 | body 9 x2 | CTA 70]
  /// right_top:    tag - [icon 26 | body 9 x2 | CTA 70] - media 120 - headline 11
  private static func mediumCtaRight(ctaRowOnTop: Bool) -> BuiltNativeLayout {
    let card = taggedCard()
    let headline = AdUI.label(size: s(11), color: AdColor.title, bold: true)
    let media = AdUI.media(height: s(120))
    let icon = AdUI.icon(s(26))
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let cta = AdUI.cta(.gradient, textSize: s(11), width: s(70))
    let row = AdUI.hstack([(icon, 0), (body, s(8)), (cta, s(8))])

    let tag = (AdUI.leading(AdUI.cornerTag()), CGFloat(0))
    let items: [(UIView, CGFloat)] =
      ctaRowOnTop
      ? [tag, (h16(row), s(8)), (h16(media), s(10)), (h16(headline), s(10))]
      : [tag, (h16(headline), 0), (h16(media), s(10)), (h16(row), s(10))]
    AdUI.fill(card, with: AdUI.vstack(items), insets: UIEdgeInsets(top: 0, left: 0, bottom: s(12), right: 0))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: icon, media: media),
      fillsParent: false)
  }

  /// Tag đè góc trái trên; hàng: [icon 24 | headline 12 / body 9 x2] - CTA 70 bên phải
  private static func smallCtaRight() -> BuiltNativeLayout {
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

  private static func meta(order: [MetaPart], body bodyPlacement: MetaBody) -> BuiltNativeLayout {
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

  // MARK: - Media 120x120 bên trái

  /// Cột phải dãn đều theo chiều cao media (chain spread_inside của ConstraintLayout).
  private static func spreadColumn(_ views: [UIView]) -> UIStackView {
    let column = UIStackView(arrangedSubviews: views)
    column.axis = .vertical
    column.alignment = .fill
    column.distribution = .equalSpacing
    return column
  }

  private static func headlineWithSponsored() -> (UIView, UILabel) {
    let headline = AdUI.label(size: s(11), color: AdColor.title, bold: true)
    return (AdUI.vstack([(headline, 0), (AdUI.leading(AdUI.sponsored(size: s(9))), s(3))]), headline)
  }

  /// [media 120 | headline 11 / tag "Ad" / body 9 x2 / CTA h30]
  private static func mediumLeftCtaRight() -> BuiltNativeLayout {
    let card = taggedCard()
    let media = AdUI.media(width: s(120), height: s(120))
    let headline = AdUI.label(size: s(11), color: AdColor.title, bold: true)
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let cta = AdUI.cta(.gradient, textSize: s(13), height: s(30))
    let column = spreadColumn([headline, AdUI.leading(AdUI.cornerTag(radius: s(2), allCorners: true)), body, cta])
    let row = AdUI.hstack(
      [(media, 0), (AdUI.pad(column, top: s(5), left: s(10), bottom: s(5), right: s(10)), 0)], alignment: .fill)
    AdUI.fill(card, with: row)
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: nil, media: media),
      fillsParent: false)
  }

  /// [media 120 | headline 11 + Sponsored / body 9 x2 / CTA h30]
  private static func mediaLeftCtaRight(outline: Bool) -> BuiltNativeLayout {
    let card = taggedCard()
    let media = AdUI.media(width: s(120), height: s(120))
    let (header, headline) = headlineWithSponsored()
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let cta = AdUI.cta(outline ? .outline : .gradient, textSize: s(13), height: s(30))
    let column = spreadColumn([header, body, cta])
    let row = AdUI.hstack(
      [(media, 0), (AdUI.pad(column, top: s(5), left: s(10), bottom: s(5), right: s(10)), 0)], alignment: .fill)
    AdUI.fill(card, with: row)
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: nil, media: media),
      fillsParent: false)
  }

  /// [media 120 | headline 11 + Sponsored / body 9 x2] - CTA full ngang bên dưới
  private static func mediaLeftCtaBottom(outline: Bool) -> BuiltNativeLayout {
    let card = taggedCard()
    let media = AdUI.media(width: s(120), height: s(120))
    let (header, headline) = headlineWithSponsored()
    let body = AdUI.label(size: s(9), color: AdColor.desc, fixedLines: 2)
    let cta = AdUI.cta(outline ? .outline : .gradient, textSize: s(13))
    let column = spreadColumn([header, body])
    let row = AdUI.hstack(
      [(media, 0), (AdUI.pad(column, top: s(10), left: s(10), bottom: s(10), right: s(10)), 0)], alignment: .fill)
    let stack = AdUI.vstack([(row, 0), (AdUI.pad(cta, left: s(12), right: s(12)), s(12))])
    AdUI.fill(card, with: stack, insets: UIEdgeInsets(top: 0, left: 0, bottom: s(12), right: 0))
    return BuiltNativeLayout(
      root: card, parts: NativeAdParts(headline: headline, body: body, cta: cta, icon: nil, media: media),
      fillsParent: false)
  }
}
