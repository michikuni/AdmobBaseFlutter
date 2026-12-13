import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/locale/app_language.dart';

const _grayscale = ColorFilter.matrix(<double>[
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0.2126, 0.7152, 0.0722, 0, 0, //
  0, 0, 0, 1, 0,
]);

/// 1 dòng ngôn ngữ, dùng chung cho Settings và Choose Language.
///
/// [radioKey]: gắn vào radio để căn bàn tay gợi ý đúng tâm radio.
/// [grayscaleFlag]: cờ xám lúc list đang khóa ở phase Loading.
class LanguageRow extends StatelessWidget {
  const LanguageRow({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
    this.enabled = true,
    this.grayscaleFlag = false,
    this.radioKey,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;
  final bool enabled;
  final bool grayscaleFlag;
  final Key? radioKey;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final flag = SvgPicture.asset(language.flagAsset, width: 32, height: 32);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Material(
        color: selected ? scheme.primary.withValues(alpha: 0.08) : scheme.surfaceContainerHighest.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: selected ? BorderSide(color: scheme.primary, width: 1.5) : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onTap : null,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Row(children: [
                grayscaleFlag ? ColorFiltered(colorFilter: _grayscale, child: flag) : flag,
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(
                      language.endonym,
                      style: textTheme.bodyLarge?.copyWith(fontWeight: selected ? FontWeight.w600 : FontWeight.normal),
                    ),
                    Text(language.english, style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant)),
                  ]),
                ),
                Icon(
                  selected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                  key: radioKey,
                  size: 24,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
