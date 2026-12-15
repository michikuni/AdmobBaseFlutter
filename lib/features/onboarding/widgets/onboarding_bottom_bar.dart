import 'package:flutter/material.dart';

import '../../../shared/l10n_ext.dart';
import '../onboarding_cubit.dart';
import 'onboarding_pager_indicator.dart';

/// Thanh điều khiển dưới cùng của Onboarding gồm pager indicator và nút Next / Done / loading.
class OnboardingBottomBar extends StatelessWidget {
  const OnboardingBottomBar({
    super.key,
    required this.page,
    required this.isFinishing,
    required this.canFinish,
    required this.onNext,
    required this.onFinish,
  });

  final int page;
  final bool isFinishing;
  final bool canFinish;
  final VoidCallback onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: SizedBox(
        height: 50,
        child: Row(
          children: [
            Expanded(child: OnboardingPagerIndicator(current: page)),
            if (isFinishing)
              const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
            else if (page == OnboardingCubit.lastPage)
              _OnboardingButton(
                text: l10n.btnDone,
                // Chỉ bấm được khi đã chọn ít nhất 1 item
                onPressed: canFinish ? onFinish : null,
              )
            else
              _OnboardingButton(text: l10n.btnNext, onPressed: onNext),
          ],
        ),
      ),
    );
  }
}

class _OnboardingButton extends StatelessWidget {
  const _OnboardingButton({required this.text, required this.onPressed});

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
      );
}
