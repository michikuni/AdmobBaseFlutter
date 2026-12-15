import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/locale/app_language.dart';
import '../../../shared/l10n_ext.dart';
import 'language_row.dart';

/// Nội dung phase Applied: hiển thị ngôn ngữ vừa áp dụng cùng biểu tượng hoàn tất.
class LanguageAppliedContent extends StatelessWidget {
  const LanguageAppliedContent({super.key, required this.language});

  final AppLanguage? language;

  @override
  Widget build(BuildContext context) => Column(children: [
        if (language != null) ...[
          const SizedBox(height: 8),
          LanguageRow(language: language!, selected: true, enabled: false, onTap: () {}),
        ],
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset('assets/images/ic_language_applied.svg', width: 64, height: 64),
              const SizedBox(height: 10),
              Text(context.l10n.languageApplied, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ]);
}
