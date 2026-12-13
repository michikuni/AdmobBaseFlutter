import GoogleMobileAds
import UIKit

// Khối dựng dùng chung cho 24 layout native iOS (NativeAdLayouts.swift).
// Kích thước theo đơn vị sdp/ssp như bản Android (thư viện intuit sdp: x * smallestWidth / 300),
// để cùng 1 layout trông giống nhau trên 2 nền tảng.

enum AdDim {
  /// Bề rộng tham chiếu như sdp Android; chặn trần để iPad không phóng quá to.
  private static var scale: CGFloat {
    let bounds = UIScreen.main.bounds
    return min(min(bounds.width, bounds.height), 600) / 300
  }

  /// `@dimen/_Xsdp` / `_Xssp`
  static func sdp(_ value: CGFloat) -> CGFloat { (value * scale).rounded() }
}

enum AdColor {
  static func hex(_ hex: UInt32, alpha: CGFloat = 1) -> UIColor {
    UIColor(
      red: CGFloat((hex >> 16) & 0xFF) / 255,
      green: CGFloat((hex >> 8) & 0xFF) / 255,
      blue: CGFloat(hex & 0xFF) / 255,
      alpha: alpha
    )
  }

  // Bộ layout small / medium / full_screen
  static let title = hex(0x1D2129)
  static let desc = hex(0x86909C)
  static let stroke = hex(0xE5E6EB)
  static let tagBg = hex(0xA9AEB8)
  static let outline = hex(0x165DFF)
  static let gradient = [hex(0x1D39C4), hex(0x2F54EB), hex(0x597EF7)]

  // Bộ template (layout_native_ad_*)
  static let templateTitle = hex(0x1F2937)
  static let templateDesc = hex(0x6B7280)
  static let templateStroke = hex(0xE5E7EB)
  static let templateBadge = hex(0xF4B400)
  static let templateCta = hex(0x4F46E5)
}

/// Label có padding (badge "Ad").
final class PaddedLabel: UILabel {
  var insets = UIEdgeInsets.zero

  override func drawText(in rect: CGRect) {
    super.drawText(in: rect.inset(by: insets))
  }

  override var intrinsicContentSize: CGSize {
    let size = super.intrinsicContentSize
    return CGSize(width: size.width + insets.left + insets.right, height: size.height + insets.top + insets.bottom)
  }
}

/// Nút CTA: nền gradient dọc (angle 270 của Android = trên xuống dưới), viền, hoặc nền đặc.
final class AdCtaButton: UIButton {
  enum Style {
    case gradient
    case outline
    case solid(UIColor)
  }

  private let gradientLayer = CAGradientLayer()
  private let radius: CGFloat?

  /// - Parameter radius: nil = bo tròn hết cỡ (`_100sdp` bên Android).
  init(style: Style, textSize: CGFloat, radius: CGFloat? = nil) {
    self.radius = radius
    super.init(frame: .zero)
    titleLabel?.font = .boldSystemFont(ofSize: textSize)
    titleLabel?.lineBreakMode = .byTruncatingTail
    titleLabel?.textAlignment = .center
    contentEdgeInsets = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
    clipsToBounds = true
    switch style {
    case .gradient:
      gradientLayer.colors = AdColor.gradient.map(\.cgColor)
      gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
      gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
      layer.insertSublayer(gradientLayer, at: 0)
      setTitleColor(.white, for: .normal)
    case .outline:
      layer.borderWidth = 1
      layer.borderColor = AdColor.outline.cgColor
      setTitleColor(AdColor.outline, for: .normal)
    case .solid(let color):
      backgroundColor = color
      setTitleColor(.white, for: .normal)
    }
    // GADNativeAdView tự xử lý click: CTA không được nhận touch (yêu cầu của Google Mobile Ads iOS)
    isUserInteractionEnabled = false
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) { fatalError() }

  override func layoutSubviews() {
    super.layoutSubviews()
    gradientLayer.frame = bounds
    layer.cornerRadius = radius ?? bounds.height / 2
  }
}

/// Các view gắn vào NativeAdView sau khi dựng layout.
struct NativeAdParts {
  var headline: UILabel
  var body: UILabel
  var cta: UIButton
  var icon: UIImageView?
  var media: MediaView?
}

/// Hàm tiện dựng view, tương đương các thẻ trong XML Android.
enum AdUI {
  static let wrapCtaHeight: CGFloat = 48 // Button wrap_content của Android (minHeight 48dp)
  static let defaultTextSize: CGFloat = 14 // TextView không set textSize (14sp)

  static func card(bg: UIColor = .white, stroke: UIColor? = nil, radius: CGFloat = 0) -> UIView {
    let view = UIView()
    view.backgroundColor = bg
    view.layer.cornerRadius = radius
    view.clipsToBounds = true
    if let stroke {
      view.layer.borderColor = stroke.cgColor
      view.layer.borderWidth = 1
    }
    return view
  }

  /// - Parameter fixedLines: tương đương `android:lines` (giữ đủ chiều cao N dòng kể cả khi text ngắn).
  static func label(
    size: CGFloat, color: UIColor, bold: Bool = false, maxLines: Int = 1, fixedLines: Int? = nil,
    text: String? = nil
  ) -> UILabel {
    let label = UILabel()
    label.font = bold ? .boldSystemFont(ofSize: size) : .systemFont(ofSize: size)
    label.textColor = color
    label.numberOfLines = fixedLines ?? maxLines
    label.lineBreakMode = .byTruncatingTail
    label.text = text
    if let fixedLines {
      let height = label.font.lineHeight * CGFloat(fixedLines)
      label.heightAnchor.constraint(equalToConstant: ceil(height)).isActive = true
    }
    label.setContentCompressionResistancePriority(.required, for: .vertical)
    return label
  }

  /// Badge "Ad" của bộ small/medium: góc trái trên card, chỉ bo góc dưới phải.
  static func cornerTag(radius: CGFloat = AdDim.sdp(3), allCorners: Bool = false) -> UILabel {
    let tag = PaddedLabel()
    tag.text = "Ad"
    tag.font = .boldSystemFont(ofSize: AdDim.sdp(8))
    tag.textColor = .white
    tag.backgroundColor = AdColor.tagBg
    tag.insets = UIEdgeInsets(top: AdDim.sdp(2), left: AdDim.sdp(4), bottom: AdDim.sdp(2), right: AdDim.sdp(4))
    tag.layer.cornerRadius = radius
    if !allCorners { tag.layer.maskedCorners = [.layerMaxXMaxYCorner] }
    tag.clipsToBounds = true
    tag.setContentHuggingPriority(.required, for: .horizontal)
    return tag
  }

  /// Badge "Ad" của bộ template (layout_native_ad_*).
  static func templateBadge() -> UILabel {
    let badge = PaddedLabel()
    badge.text = "Ad"
    badge.font = .boldSystemFont(ofSize: AdDim.sdp(8))
    badge.textColor = .white
    badge.backgroundColor = AdColor.templateBadge
    badge.insets = UIEdgeInsets(top: AdDim.sdp(1), left: AdDim.sdp(4), bottom: AdDim.sdp(1), right: AdDim.sdp(4))
    badge.layer.cornerRadius = AdDim.sdp(3)
    badge.clipsToBounds = true
    badge.setContentHuggingPriority(.required, for: .horizontal)
    badge.setContentCompressionResistancePriority(.required, for: .horizontal)
    return badge
  }

  static func sponsored(size: CGFloat = defaultTextSize) -> UILabel {
    label(size: size, color: AdColor.desc, text: "Sponsored")
  }

  static func icon(_ size: CGFloat) -> UIImageView {
    let view = UIImageView()
    view.contentMode = .scaleAspectFill
    view.clipsToBounds = true
    fix(view, width: size, height: size)
    return view
  }

  static func media(width: CGFloat? = nil, height: CGFloat? = nil) -> MediaView {
    let view = MediaView()
    view.contentMode = .scaleAspectFit
    fix(view, width: width, height: height)
    return view
  }

  /// - Parameter height: nil = wrap_content (48).
  static func cta(
    _ style: AdCtaButton.Style, textSize: CGFloat, width: CGFloat? = nil, height: CGFloat? = nil,
    radius: CGFloat? = nil
  ) -> AdCtaButton {
    let button = AdCtaButton(style: style, textSize: textSize, radius: radius)
    fix(button, width: width, height: height ?? wrapCtaHeight)
    return button
  }

  @discardableResult
  static func fix<V: UIView>(_ view: V, width: CGFloat? = nil, height: CGFloat? = nil) -> V {
    view.translatesAutoresizingMaskIntoConstraints = false
    if let width { view.widthAnchor.constraint(equalToConstant: width).isActive = true }
    if let height { view.heightAnchor.constraint(equalToConstant: height).isActive = true }
    return view
  }

  /// Stack dọc fill ngang. `items`: (view, khoảng cách phía trên view đó).
  static func vstack(_ items: [(UIView, CGFloat)], alignment: UIStackView.Alignment = .fill) -> UIStackView {
    let stack = UIStackView(arrangedSubviews: items.map(\.0))
    stack.axis = .vertical
    stack.alignment = alignment
    for index in items.indices.dropFirst() {
      stack.setCustomSpacing(items[index].1, after: items[index - 1].0)
    }
    return stack
  }

  /// Stack ngang. `items`: (view, khoảng cách phía trước view đó).
  static func hstack(_ items: [(UIView, CGFloat)], alignment: UIStackView.Alignment = .center) -> UIStackView {
    let stack = UIStackView(arrangedSubviews: items.map(\.0))
    stack.axis = .horizontal
    stack.alignment = alignment
    for index in items.indices.dropFirst() {
      stack.setCustomSpacing(items[index].1, after: items[index - 1].0)
    }
    return stack
  }

  /// Bọc view kèm margin (layout_margin*).
  static func pad(_ view: UIView, top: CGFloat = 0, left: CGFloat = 0, bottom: CGFloat = 0, right: CGFloat = 0)
    -> UIView
  {
    let container = UIView()
    container.addSubview(view)
    view.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      view.topAnchor.constraint(equalTo: container.topAnchor, constant: top),
      view.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: left),
      view.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -right),
      view.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -bottom),
    ])
    return container
  }

  /// View wrap_content nằm sát trái (không kéo giãn theo stack).
  static func leading(_ view: UIView) -> UIView {
    let container = UIView()
    container.addSubview(view)
    view.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      view.topAnchor.constraint(equalTo: container.topAnchor),
      view.bottomAnchor.constraint(equalTo: container.bottomAnchor),
      view.leadingAnchor.constraint(equalTo: container.leadingAnchor),
      view.trailingAnchor.constraint(lessThanOrEqualTo: container.trailingAnchor),
    ])
    return container
  }

  /// Label cao theo ô cha nhưng text bám trên (gravity=top).
  static func topAligned(_ view: UIView) -> UIView {
    let container = UIView()
    container.addSubview(view)
    view.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      view.topAnchor.constraint(equalTo: container.topAnchor),
      view.leadingAnchor.constraint(equalTo: container.leadingAnchor),
      view.trailingAnchor.constraint(equalTo: container.trailingAnchor),
      view.bottomAnchor.constraint(lessThanOrEqualTo: container.bottomAnchor),
    ])
    view.setContentCompressionResistancePriority(.defaultLow, for: .vertical)
    return container
  }

  /// Gắn [content] vào [parent] full 4 cạnh với padding.
  static func fill(_ parent: UIView, with content: UIView, insets: UIEdgeInsets = .zero) {
    parent.addSubview(content)
    content.translatesAutoresizingMaskIntoConstraints = false
    NSLayoutConstraint.activate([
      content.topAnchor.constraint(equalTo: parent.topAnchor, constant: insets.top),
      content.leadingAnchor.constraint(equalTo: parent.leadingAnchor, constant: insets.left),
      content.trailingAnchor.constraint(equalTo: parent.trailingAnchor, constant: -insets.right),
      content.bottomAnchor.constraint(equalTo: parent.bottomAnchor, constant: -insets.bottom),
    ])
  }
}
