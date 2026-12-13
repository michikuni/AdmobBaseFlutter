import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app/router.dart';
import '../../core/ads/consent_manager.dart';
import '../../core/links/app_links.dart';
import '../../core/utils/external_actions.dart';
import '../../shared/l10n_ext.dart';

/// Language / Terms / Privacy / Rate / Share / Feedback (+ Privacy Options khi user thuộc khu vực
/// GDPR yêu cầu) + version.
class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  static const _appName = 'AdmobBase';

  late final Future<(PackageInfo, bool)> _info = _load();

  static Future<(PackageInfo, bool)> _load() async =>
      (await PackageInfo.fromPlatform(), await ConsentManager.isPrivacyOptionsRequired());

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return FutureBuilder<(PackageInfo, bool)>(
      future: _info,
      builder: (context, snapshot) {
        final info = snapshot.data?.$1;
        final showPrivacyOptions = snapshot.data?.$2 ?? false;
        return Scaffold(
          appBar: AppBar(title: Text(l10n.settingsTitle)),
          body: Column(children: [
            Expanded(
              child: ListView(children: [
                _item(l10n.settingsLanguage, Icons.language, () => context.push(Routes.languageSettings)),
                _item(l10n.settingsTerms, Icons.description_outlined,
                    () => ExternalActions.openUrl(AppLinks.termsOfService)),
                _item(l10n.settingsPrivacyPolicy, Icons.privacy_tip_outlined,
                    () => ExternalActions.openUrl(AppLinks.privacyPolicy)),
                _item(l10n.settingsRate, Icons.star_outline, ExternalActions.rateApp),
                _item(l10n.settingsShare, Icons.share_outlined, () {
                  if (info == null) return;
                  ExternalActions.shareText(l10n.shareAppText(_appName, AppLinks.storeUrl(info.packageName)));
                }),
                _item(l10n.settingsFeedback, Icons.mail_outline, () {
                  ExternalActions.sendEmail(
                    to: AppLinks.supportEmail,
                    subject: l10n.feedbackEmailSubject(_appName),
                    body: '\n\n---\nApp version: ${info?.version}\n'
                        'OS: ${Platform.operatingSystem} ${Platform.operatingSystemVersion}',
                  );
                }),
                // GDPR: bắt buộc có entry point đổi consent với user thuộc khu vực yêu cầu
                if (showPrivacyOptions)
                  _item(l10n.settingsPrivacyOptions, Icons.shield_outlined, ConsentManager.showPrivacyOptionsForm),
              ]),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(info == null ? '' : l10n.settingsVersion(info.version),
                    style: Theme.of(context).textTheme.bodySmall),
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _item(String title, IconData icon, VoidCallback onTap) => ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      );
}
