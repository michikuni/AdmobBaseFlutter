import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/ads/consent_manager.dart';
import '../../core/firebase/push_service.dart';
import '../../shared/l10n_ext.dart';

class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(text,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                )),
      );
}

class AdTestButton extends StatelessWidget {
  const AdTestButton({super.key, required this.label, required this.onPressed, this.active = false});

  final String label;
  final VoidCallback onPressed;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size.fromHeight(52)),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: active
          ? FilledButton(onPressed: onPressed, style: style, child: Text(label))
          : FilledButton.tonal(onPressed: onPressed, style: style, child: Text(label)),
    );
  }
}

/// Test consent không cần cài lại app: bật Force EEA (debug) -> Reset -> Gather -> form UMP hiện
/// (cần đã tạo GDPR message trên AdMob console). iOS: sau UMP sẽ hỏi ATT nếu chưa hỏi.
class ConsentDebugSection extends StatefulWidget {
  const ConsentDebugSection({super.key, required this.onMessage});

  final ValueChanged<String> onMessage;

  @override
  State<ConsentDebugSection> createState() => _ConsentDebugSectionState();
}

class _ConsentDebugSectionState extends State<ConsentDebugSection> {
  late Future<String> _status = ConsentManager.statusDebugString();

  void _refresh() => setState(() => _status = ConsentManager.statusDebugString());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 16),
      SectionLabel(l10n.homeSectionConsent),
      FutureBuilder<String>(
        future: _status,
        builder: (_, snapshot) => Text(snapshot.data ?? '…', style: Theme.of(context).textTheme.bodySmall),
      ),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.consentForceEea),
        value: ConsentManager.isDebugEeaForced,
        onChanged: (value) async {
          await ConsentManager.setDebugEeaForced(value);
          _refresh();
        },
      ),
      AdTestButton(
        label: l10n.consentReset,
        onPressed: () async {
          await ConsentManager.reset();
          _refresh();
          widget.onMessage(l10n.consentResetDone);
        },
      ),
      AdTestButton(
        label: l10n.consentGather,
        onPressed: () async {
          final allowed = await ConsentManager.gatherConsent();
          _refresh();
          widget.onMessage(l10n.consentGatherResult('$allowed'));
        },
      ),
      AdTestButton(
        label: l10n.consentPrivacyForm,
        onPressed: () async {
          await ConsentManager.showPrivacyOptionsForm();
          _refresh();
        },
      ),
    ]);
  }
}

/// Test push: xin quyền -> lấy token (copy clipboard + log) -> Firebase console > Messaging >
/// Send test message. iOS cần capability Push Notifications + APNs key, máy thật.
class FcmDebugSection extends StatefulWidget {
  const FcmDebugSection({super.key, required this.onMessage});

  final ValueChanged<String> onMessage;

  @override
  State<FcmDebugSection> createState() => _FcmDebugSectionState();
}

class _FcmDebugSectionState extends State<FcmDebugSection> {
  String? _token;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 16),
      SectionLabel(l10n.homeSectionFcm),
      AdTestButton(
        label: l10n.fcmRequestPermission,
        onPressed: () async {
          if (!PushService.isAvailable) return widget.onMessage(l10n.fcmNotConfigured);
          final granted = await PushService.requestPermission();
          widget.onMessage(granted ? l10n.notifPermissionGranted : l10n.notifPermissionDenied);
        },
      ),
      AdTestButton(
        label: l10n.fcmGetToken,
        onPressed: () async {
          if (!PushService.isAvailable) return widget.onMessage(l10n.fcmNotConfigured);
          final token = await PushService.fetchToken();
          setState(() => _token = token);
          if (token == null) return widget.onMessage(l10n.fcmTokenFailed);
          await Clipboard.setData(ClipboardData(text: token));
          widget.onMessage(l10n.fcmTokenCopied);
        },
      ),
      if (_token != null) SelectableText(_token!, style: Theme.of(context).textTheme.bodySmall),
      if (Platform.isIOS) const SizedBox(height: 24),
    ]);
  }
}
