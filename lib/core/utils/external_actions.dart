import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../links/app_links.dart';

/// Mở link / share / email / rate - chạy giống nhau trên Android và iOS.
class ExternalActions {
  ExternalActions._();

  static Future<void> openUrl(String url) =>
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);

  static Future<void> shareText(String text) => SharePlus.instance.share(ShareParams(text: text));

  static Future<void> sendEmail({required String to, required String subject, required String body}) =>
      launchUrl(Uri(
        scheme: 'mailto',
        path: to,
        query: 'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
      ));

  /// In-App Review (Play / StoreKit). Hệ thống có thể không hiện (quota) -> mở trang store.
  static Future<void> rateApp() async {
    final review = InAppReview.instance;
    try {
      if (await review.isAvailable()) {
        await review.requestReview();
        return;
      }
    } catch (e) {
      debugPrint('ExternalActions: in-app review lỗi - $e');
    }
    await review.openStoreListing(appStoreId: AppLinks.appStoreId);
  }
}
