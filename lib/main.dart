import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/router.dart';
import 'core/ads/ad_config.dart';
import 'core/ads/consent_manager.dart';
import 'core/ads/fullscreen/app_open_ad_manager.dart';
import 'core/firebase/firebase_bootstrap.dart';
import 'core/firebase/remote_config_service.dart';
import 'core/storage/prefs.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();
  await FirebaseBootstrap.init();
  // Đăng ký nghe Remote Config TRƯỚC khi init để nhận cả giá trị đã activate từ phiên trước
  AdConfig.init();
  await RemoteConfigService.init(); // fetch chạy nền, Splash chờ có timeout
  await ConsentManager.loadCachedState();
  AppOpenAdManager.register();
  bindAppOpenBlockingToRouter(appRouter);
  runApp(const AdmobBaseApp());
}
