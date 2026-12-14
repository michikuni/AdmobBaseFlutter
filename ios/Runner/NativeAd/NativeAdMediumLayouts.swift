import GoogleMobileAds
import UIKit

/// Nhóm layout Native Ad kích thước Medium (bao gồm template medium, horizontal và media-left).
extension NativeAdLayouts {
  // MARK: - Template Medium (badge vàng, CTA nền đặc bo 8)

  /// LinearLayout dọc padding 10: [icon 37 | (badge + headline 12) / body 10] - media 133 - CTA 38
  static func templateMedium() -> BuiltNativeLayout {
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
  static func templateMediumHorizontal() -> BuiltNativeLayout {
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

  // MARK: - Tagged & Meta Medium

  static func mediumCtaTop() -> BuiltNativeLayout {
    tagged(ctaFirst: true, withMedia: true)
  }

  /// right_bottom: tag - headline 11 - media 120 - [icon 26 | body 9 x2 | CTA 70]
  /// right_top:    tag - [icon 26 | body 9 x2 | CTA 70] - media 120 - headline 11
  static func mediumCtaRight(ctaRowOnTop: Bool) -> BuiltNativeLayout {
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

  static func mediumMetaHighCtaBottom() -> BuiltNativeLayout {
    meta(order: [.content, .media, .cta], body: .inContent)
  }

  static func mediumMetaHighCtaTop() -> BuiltNativeLayout {
    meta(order: [.cta, .content, .media], body: .inContent)
  }

  static func mediumMetaLowCtaBottom() -> BuiltNativeLayout {
    meta(order: [.content, .media, .cta], body: .besideCta)
  }

  static func mediumMetaLowCtaTop() -> BuiltNativeLayout {
    meta(order: [.cta, .media, .content], body: .besideCta)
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
  static func mediumLeftCtaRight() -> BuiltNativeLayout {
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
  static func mediaLeftCtaRight(outline: Bool) -> BuiltNativeLayout {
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
  static func mediaLeftCtaBottom(outline: Bool) -> BuiltNativeLayout {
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
