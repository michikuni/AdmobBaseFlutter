import 'package:flutter/services.dart';

import 'native_layout.dart';

/// Chiều cao thật của 1 layout native ở 1 bề rộng, đo bên native (Android inflate XML + measure,
/// iOS Auto Layout) qua channel `admob_base/native_ad_sizer`. Platform view của Flutter cần chiều
/// cao cố định còn layout native là wrap_content: đo trước để giữ chỗ + skeleton đúng bằng ad.
class NativeAdSizer {
  NativeAdSizer._();

  static const _channel = MethodChannel('admob_base/native_ad_sizer');
  static final _cache = <String, double>{};
  static final _pending = <String, Future<double>>{};

  static String _key(NativeLayout layout, double width) => '${layout.layoutName}@${width.round()}';

  /// Đã đo rồi thì trả luôn (đồng bộ), chưa thì null.
  static double? cached(NativeLayout layout, double width) => _cache[_key(layout, width)];

  static Future<double> measure(NativeLayout layout, double width) {
    final key = _key(layout, width);
    final cached = _cache[key];
    if (cached != null) return Future.value(cached);
    return _pending[key] ??= _channel
        .invokeMethod<double>('measure', {'layout': layout.layoutName, 'width': width})
        .then((height) => _cache[key] = height ?? layout.estimatedHeight)
        .catchError((_) => layout.estimatedHeight)
        .whenComplete(() => _pending.remove(key));
  }
}
