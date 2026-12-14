import 'package:flutter/material.dart';

import '../onboarding_cubit.dart';

/// Indicator dạng chấm tròn thể hiện trang hiện tại của Onboarding.
class OnboardingPagerIndicator extends StatelessWidget {
  const OnboardingPagerIndicator({
    super.key,
    required this.current,
    this.count = OnboardingCubit.pageCount,
  });

  final int current;
  final int count;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsetsDirectional.only(end: 6),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: i == current ? scheme.primary : scheme.outlineVariant,
            ),
          ),
      ],
    );
  }
}
