import 'package:flutter/material.dart';

import '../../../shared/l10n_ext.dart';

/// Sample data - thay bằng data thật của app.
const onboardingSampleGames = [
  'Arena Of Valor',
  'League Of Legends',
  'PUBG',
  'Free Fire',
  'Clash Of Clans',
  'Wild Rift',
];

/// Page chọn sở thích/game trong Onboarding.
class OnboardingGamesSlide extends StatelessWidget {
  const OnboardingGamesSlide({
    super.key,
    required this.selected,
    required this.onToggle,
    this.games = onboardingSampleGames,
  });

  final Set<String> selected;
  final ValueChanged<String> onToggle;
  final List<String> games;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: Text(context.l10n.onboardingTitle, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Text(
            context.l10n.onboardingSubtitle,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 12),
            children: [
              for (final game in games)
                OnboardingGameItem(
                  title: game,
                  selected: selected.contains(game),
                  onToggle: () => onToggle(game),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 1 dòng item trong danh sách chọn sở thích ở page cuối Onboarding.
class OnboardingGameItem extends StatelessWidget {
  const OnboardingGameItem({
    super.key,
    required this.title,
    required this.selected,
    required this.onToggle,
  });

  final String title;
  final bool selected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Material(
        color: selected ? scheme.primary.withValues(alpha: 0.08) : scheme.surfaceContainerHighest.withValues(alpha: 0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: selected ? BorderSide(color: scheme.primary, width: 1.5) : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: CheckboxListTile(
          value: selected,
          onChanged: (_) => onToggle(),
          title: Text(title, style: TextStyle(fontWeight: selected ? FontWeight.w600 : FontWeight.normal)),
        ),
      ),
    );
  }
}
