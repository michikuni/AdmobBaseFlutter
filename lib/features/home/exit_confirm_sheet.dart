import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/ads/ad_config.dart';
import '../../core/ads/ad_placement.dart';
import '../../core/ads/native/placement_native_ad.dart';
import '../../shared/l10n_ext.dart';
import '../../shared/widgets/primary_button.dart';

/// Sheet xác nhận thoát app (back ở Home) kèm native - CHỈ Android: iOS không có nút back và Apple
/// không cho app tự thoát. Placement tắt thì sheet vẫn là dialog xác nhận thường.
Future<void> showExitConfirmSheet(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        final l10n = context.l10n;
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(l10n.exitTitle, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(l10n.exitMessage,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
              ),
              if (AdConfig.isPlacementEnabled(AdPlacement.nativeExit))
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: PlacementNativeAd(placement: AdPlacement.nativeExit),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: PrimaryButton(text: l10n.btnExit, onPressed: () => SystemNavigator.pop()),
              ),
              TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.btnCancel)),
            ]),
          ),
        );
      },
    );
