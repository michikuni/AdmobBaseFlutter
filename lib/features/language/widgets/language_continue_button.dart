import 'package:flutter/material.dart';

import '../../../shared/l10n_ext.dart';
import '../../../shared/widgets/primary_button.dart';

/// Nút Continue nổi phía trên danh sách ngôn ngữ (không làm xê dịch list hoặc ad).
class LanguageContinueButton extends StatelessWidget {
  const LanguageContinueButton({
    super.key,
    required this.visible,
    required this.onPressed,
  });

  final bool visible;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 200),
        child: IgnorePointer(
          ignoring: !visible,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: PrimaryButton(text: context.l10n.btnContinue, onPressed: onPressed),
          ),
        ),
      ),
    );
  }
}
