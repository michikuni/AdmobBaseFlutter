// STUB - file này sẽ bị `flutterfire configure` ghi đè bằng cấu hình thật.
//
// Chưa chạy flutterfire: [DefaultFirebaseOptions.currentPlatform] ném lỗi, FirebaseBootstrap
// thử tiếp cấu hình native (android/app/google-services.json, ios/Runner/GoogleService-Info.plist);
// không có nữa thì mọi wrapper Firebase no-op, app vẫn chạy bình thường.
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform =>
      throw UnsupportedError('Firebase chưa cấu hình - chạy `flutterfire configure`.');
}
