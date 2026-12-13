import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ads_master.dart';
import '../fullscreen/ad_revenue.dart';
import 'native_layout.dart';

/// Factory native đăng ký bên native (MainActivity.kt / AppDelegate.swift).
const nativeAdFactoryId = 'admobBaseNative';

/// Ad giữ trong pool quá 1 giờ coi như hết hạn (khuyến nghị Google).
const _adExpiry = Duration(hours: 1);

enum NativeAdLoadState { loading, loaded, failed }

/// 1 lượt request native, tách khỏi UI để load trước được từ màn khác ([NativeAdPreloader]).
///
/// Khác bản Kotlin: layout được chọn LÚC LOAD (factory native dựng view ngay khi ad về), nên 1
/// request gắn với 1 cặp (ad unit, layout).
class NativeAdRequest {
  NativeAdRequest(this.adUnitId, this.layout);

  final String adUnitId;
  final NativeLayout layout;
  final state = ValueNotifier(NativeAdLoadState.loading);

  /// Listener của SDK cố định lúc tạo ad, nên UI gắn callback impression qua đây lúc hiển thị.
  VoidCallback? onImpression;

  NativeAd? _ad;
  final _loadedAt = Stopwatch();
  bool _disposed = false;

  NativeAd? get ad => state.value == NativeAdLoadState.loaded ? _ad : null;

  bool get isExpired => state.value == NativeAdLoadState.loaded && _loadedAt.elapsed > _adExpiry;

  void load() {
    final ad = NativeAd(
      adUnitId: adUnitId,
      factoryId: nativeAdFactoryId,
      customOptions: {'layout': layout.layoutName},
      request: const AdRequest(),
      nativeAdOptions: NativeAdOptions(adChoicesPlacement: AdChoicesPlacement.topRightCorner),
      listener: NativeAdListener(
        onAdLoaded: (_) {
          if (_disposed) return;
          _loadedAt.start();
          state.value = NativeAdLoadState.loaded;
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _ad = null;
          if (!_disposed) state.value = NativeAdLoadState.failed;
        },
        onAdImpression: (_) => onImpression?.call(),
        onPaidEvent: logRevenue('native', adUnitId),
      ),
    );
    _ad = ad;
    ad.load();
  }

  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _ad?.dispose();
    _ad = null;
    state.dispose();
  }
}

/// Pool native load sẵn, theo (ad unit, layout). NativeAdTemplate luôn lấy từ pool trước, pool
/// rỗng mới tự request - màn nào cũng dùng được, có preload hay không.
class NativeAdPreloader {
  NativeAdPreloader._();

  static final _pool = <String, List<NativeAdRequest>>{};

  static String _key(String adUnitId, NativeLayout layout) => '$adUnitId|${layout.layoutName}';

  /// Request thêm [count] ad vào pool. [adUnitId] = null (placement tắt / công tắc tổng) -> bỏ qua.
  static void preload(String? adUnitId, NativeLayout layout, int count) {
    if (!AdsMaster.isEnabled || adUnitId == null) return;
    final queue = _pool.putIfAbsent(_key(adUnitId, layout), () => []);
    for (var i = 0; i < count; i++) {
      queue.add(NativeAdRequest(adUnitId, layout)..load());
    }
  }

  /// Lấy 1 request cho UI: ưu tiên ad đã load xong, không thì request đang load dở. Rỗng -> null.
  static NativeAdRequest? take(String adUnitId, NativeLayout layout) {
    final queue = _pool[_key(adUnitId, layout)];
    if (queue == null) return null;
    queue.removeWhere((request) {
      final drop = request.state.value == NativeAdLoadState.failed || request.isExpired;
      if (drop) request.dispose();
      return drop;
    });
    if (queue.isEmpty) return null;
    final next = queue.firstWhere((r) => r.ad != null, orElse: () => queue.first);
    queue.remove(next);
    return next;
  }
}
