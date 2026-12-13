import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/ads/ad_config.dart';
import '../../core/ads/banner/banner_ad_widget.dart';
import '../../core/ads/fullscreen/app_open_ad_manager.dart';
import '../../core/ads/fullscreen/interstitial_ad_manager.dart';
import '../../core/ads/fullscreen/rewarded_ad_manager.dart';
import '../../core/ads/native/native_ad_template.dart';
import '../../core/ads/native/native_layout.dart';
import '../../shared/l10n_ext.dart';
import '../../shared/widgets/app_logo.dart';
import 'debug_sections.dart';
import 'exit_confirm_sheet.dart';

/// Home demo: khu test mọi format ad + 24 layout native + consent + FCM. Khu test luôn dùng ID test.
/// Xóa / thay bằng nội dung thật khi làm app.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

enum _Inline { banner, nativeMedium, nativeHorizontal, nativeVideo }

class _HomePageState extends State<HomePage> {
  _Inline? _openInline;
  NativeLayout? _openLayout;

  void _toast(String message) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 2)));

  void _onStatus(bool loading) => _toast(loading ? context.l10n.testAdLoading : context.l10n.testAdLoadFailed);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      // Android back ở Home -> hỏi xác nhận thoát (kèm native). iOS không có back nên không bao giờ vào đây.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && defaultTargetPlatform == TargetPlatform.android) showExitConfirmSheet(context);
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('AdmobBase'),
          actions: [
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: l10n.cdSettings,
              onPressed: () => context.push(Routes.settings),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Center(child: AppLogo(size: 56)),
            const SizedBox(height: 12),
            Text(l10n.homeAdTestTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(l10n.homeAdTestSubtitle, textAlign: TextAlign.center),
            const SizedBox(height: 20),

            // ---- Fullscreen: bấm là load & show ngay ----
            SectionLabel(l10n.homeSectionFullscreen),
            AdTestButton(
              label: l10n.adTypeInterstitial,
              onPressed: () => InterstitialAdManager.loadAndShowForTest(onStatus: _onStatus),
            ),
            AdTestButton(
              label: l10n.adTypeRewarded,
              onPressed: () => RewardedAdManager.loadAndShowRewarded(
                onStatus: _onStatus,
                onReward: (r) => _toast(l10n.testAdRewardEarned(r.amount.toInt(), r.type)),
              ),
            ),
            AdTestButton(
              label: l10n.adTypeRewardedInterstitial,
              onPressed: () => RewardedAdManager.loadAndShowRewardedInterstitial(
                onStatus: _onStatus,
                onReward: (r) => _toast(l10n.testAdRewardEarned(r.amount.toInt(), r.type)),
              ),
            ),
            AdTestButton(
              label: l10n.adTypeAppOpen,
              onPressed: () => AppOpenAdManager.loadAndShowForTest(onStatus: _onStatus),
            ),
            const SizedBox(height: 16),

            // ---- Inline: bấm để bật/tắt preview ngay dưới nút ----
            SectionLabel(l10n.homeSectionInline),
            for (final (format, label) in [
              (_Inline.banner, l10n.adTypeBanner),
              (_Inline.nativeMedium, l10n.adTypeNativeMedium),
              (_Inline.nativeHorizontal, l10n.adTypeNativeHorizontal),
              (_Inline.nativeVideo, l10n.adTypeNativeVideo),
            ]) ...[
              AdTestButton(
                label: label,
                active: _openInline == format,
                onPressed: () => setState(() {
                  _openLayout = null;
                  _openInline = _openInline == format ? null : format;
                }),
              ),
              if (_openInline == format) Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: _inline(format)),
            ],
            const SizedBox(height: 16),

            // ---- 24 layout native (type_layout): xem thử từng cái ----
            SectionLabel(l10n.homeSectionNativeLayouts),
            for (final layout in NativeLayout.values) ...[
              AdTestButton(
                label: layout.layoutName.replaceFirst('layout_native_', ''),
                active: _openLayout == layout,
                onPressed: () => setState(() {
                  _openInline = null;
                  _openLayout = _openLayout == layout ? null : layout;
                }),
              ),
              if (_openLayout == layout)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: layout.fillsParent
                      // Layout full cao theo cha nên cần chiều cao cố định khi nằm trong list cuộn
                      ? SizedBox(height: 560, child: NativeAdTemplate(adUnitId: AdConfig.testNative, layout: layout))
                      : NativeAdTemplate(adUnitId: AdConfig.testNative, layout: layout),
                ),
            ],

            // ---- Consent (UMP / ATT) + push (FCM) ----
            ConsentDebugSection(onMessage: _toast),
            FcmDebugSection(onMessage: _toast),
          ],
        ),
      ),
    );
  }

  Widget _inline(_Inline format) => switch (format) {
        _Inline.banner => BannerAdWidget(adUnitId: AdConfig.testBanner),
        _Inline.nativeMedium => NativeAdTemplate(adUnitId: AdConfig.testNative, layout: NativeLayout.medium),
        _Inline.nativeHorizontal =>
          NativeAdTemplate(adUnitId: AdConfig.testNative, layout: NativeLayout.mediumHorizontal),
        _Inline.nativeVideo => NativeAdTemplate(adUnitId: AdConfig.testNativeVideo, layout: NativeLayout.medium),
      };
}
