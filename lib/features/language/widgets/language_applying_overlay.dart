import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../shared/l10n_ext.dart';

/// Lớp phủ hiển thị trong phase Applying khi đang áp dụng ngôn ngữ.
class LanguageApplyingOverlay extends StatelessWidget {
  const LanguageApplyingOverlay({super.key});

  @override
  Widget build(BuildContext context) => ColoredBox(
        color: Colors.black.withValues(alpha: 0.75),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('assets/lottie/loading_basic_light.json', width: 64, height: 64),
            const SizedBox(height: 10),
            Text(
              context.l10n.languageApplying,
              style: const TextStyle(color: Colors.white),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
}
