import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/locale/locale_cubit.dart';
import '../../shared/l10n_ext.dart';
import 'widgets/language_row.dart';

/// Màn Language mở từ Settings: chọn là áp dụng ngay, không Continue / không ad.
/// Lần mở app đầu tiên dùng ChooseLanguagePage.
class LanguageSettingsPage extends StatelessWidget {
  const LanguageSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final languages = LocaleRepository.languagesForDisplay();
    final selected = context.watch<LocaleCubit>().state;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.languageTitle)),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: languages.length,
        itemBuilder: (context, index) {
          final language = languages[index];
          return LanguageRow(
            language: language,
            selected: language.code == selected,
            onTap: () => context.read<LocaleCubit>().select(language.code),
          );
        },
      ),
    );
  }
}
