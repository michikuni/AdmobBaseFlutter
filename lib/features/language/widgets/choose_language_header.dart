import 'package:flutter/material.dart';

import '../../../shared/l10n_ext.dart';
import '../choose_language_cubit.dart';

/// Header của màn Choose Language: tiêu đề, phụ đề theo phase và thanh progress giữ chỗ cố định.
class ChooseLanguageHeader extends StatelessWidget {
  const ChooseLanguageHeader({
    super.key,
    required this.phase,
    required this.progress,
  });

  final ChoosePhase phase;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: Text(
            l10n.languageTitle,
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        if (phase != ChoosePhase.applied)
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
            child: Text(
              phase == ChoosePhase.loading ? l10n.languageLoading : l10n.languageSubtitle,
              style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
        // Luôn giữ chỗ cho progress để list không nhảy lên khi hết Loading
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: SizedBox(
            height: 4,
            child: phase == ChoosePhase.loading
                ? AnimatedBuilder(
                    animation: progress,
                    builder: (_, _) => LinearProgressIndicator(value: progress.value),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
