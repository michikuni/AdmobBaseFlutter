import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/native_ad_slot.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../core/storage/prefs.dart';
import '../../shared/l10n_ext.dart';
import '../../shared/widgets/app_logo.dart';
import '../../shared/widgets/primary_button.dart';

/// Màn cuối của luồng mở app. Play đi thẳng Home, TUYỆT ĐỐI không gắn fullscreen ad vào nút này
/// (policy Play cấm ad "after a user has clicked on a button, and before the action intended by
/// the button click has taken effect"). Interstitial đã show trước màn này.
class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final adEnabled = AdConfig.canShowPlacement(AdPlacement.nativeGetStarted);
    return Scaffold(
      body: SafeArea(
        child: Column(children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                const AppLogo(size: 96),
                const SizedBox(height: 20),
                Text(l10n.startTitle,
                    textAlign: TextAlign.center, style: text.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(l10n.startSubtitle,
                    textAlign: TextAlign.center, style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant)),
                const SizedBox(height: 28),
                PrimaryButton(
                  text: l10n.btnPlay,
                  onPressed: () async {
                    // Đánh dấu đã qua hết luồng -> các lần mở app sau Splash đi thẳng Home
                    await OnboardingPrefs.setCompleted();
                    if (context.mounted) context.go(Routes.home);
                  },
                ),
              ]),
            ),
          ),
          if (adEnabled)
            const NativeAdSlot(
              placement: AdPlacement.nativeGetStarted,
              child: PlacementNativeAd(placement: AdPlacement.nativeGetStarted),
            ),
        ]),
      ),
    );
  }
}
