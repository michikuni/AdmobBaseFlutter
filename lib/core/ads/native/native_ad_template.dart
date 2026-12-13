import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ads_master.dart';
import 'ad_skeleton.dart';
import 'native_ad_request.dart';
import 'native_ad_sizer.dart';
import 'native_layout.dart';

/// Core dùng chung cho mọi native ad: lấy ad khi vào cây widget (từ [NativeAdPreloader], không có
/// thì tự load), dispose khi rời, skeleton giữ chỗ lúc load, collapse khi fail.
///
/// Layout wrap_content: cao đúng bằng chiều cao đo từ native ([NativeAdSizer]).
/// Layout full: cao theo cha (đặt trong Expanded / SizedBox).
///
/// Công tắc tổng ([AdsMaster]) tắt giữa session -> widget con bị gỡ, ad dispose ngay.
class NativeAdTemplate extends StatelessWidget {
  const NativeAdTemplate({
    super.key,
    required this.adUnitId,
    required this.layout,
    this.onAdLoaded,
    this.onAdFailedToLoad,
    this.onAdImpression,
  });

  final String? adUnitId;
  final NativeLayout layout;
  final VoidCallback? onAdLoaded;
  final VoidCallback? onAdFailedToLoad;

  /// SDK ghi nhận impression - cho các màn chờ ad rồi mới đi tiếp ([AdWait]).
  final VoidCallback? onAdImpression;

  @override
  Widget build(BuildContext context) {
    final enabled = context.watch<AdsMaster>().state;
    final id = adUnitId;
    if (!enabled || id == null) return const SizedBox.shrink();
    return _NativeAdHost(
      key: ValueKey('$id|${layout.layoutName}'),
      adUnitId: id,
      layout: layout,
      onAdLoaded: onAdLoaded,
      onAdFailedToLoad: onAdFailedToLoad,
      onAdImpression: onAdImpression,
    );
  }
}

class _NativeAdHost extends StatefulWidget {
  const _NativeAdHost({
    super.key,
    required this.adUnitId,
    required this.layout,
    this.onAdLoaded,
    this.onAdFailedToLoad,
    this.onAdImpression,
  });

  final String adUnitId;
  final NativeLayout layout;
  final VoidCallback? onAdLoaded;
  final VoidCallback? onAdFailedToLoad;
  final VoidCallback? onAdImpression;

  @override
  State<_NativeAdHost> createState() => _NativeAdHostState();
}

class _NativeAdHostState extends State<_NativeAdHost> {
  late final NativeAdRequest _request;
  bool _reported = false;

  @override
  void initState() {
    super.initState();
    _request = NativeAdPreloader.take(widget.adUnitId, widget.layout) ??
        (NativeAdRequest(widget.adUnitId, widget.layout)..load());
    _request.onImpression = () => widget.onAdImpression?.call();
    _request.state.addListener(_onStateChanged);
    // Ad preload có thể đã sẵn từ đầu: báo theo state, không chờ callback của SDK
    WidgetsBinding.instance.addPostFrameCallback((_) => _report());
  }

  void _onStateChanged() {
    if (!mounted) return;
    setState(() {});
    _report();
  }

  void _report() {
    if (!mounted || _reported) return;
    switch (_request.state.value) {
      case NativeAdLoadState.loaded:
        _reported = true;
        widget.onAdLoaded?.call();
      case NativeAdLoadState.failed:
        _reported = true;
        widget.onAdFailedToLoad?.call();
      case NativeAdLoadState.loading:
        break;
    }
  }

  @override
  void dispose() {
    _request.state.removeListener(_onStateChanged);
    _request.onImpression = null;
    _request.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = _request.state.value;
    // No-fill / lỗi mạng -> không chiếm chỗ
    if (state == NativeAdLoadState.failed) return const SizedBox.shrink();

    if (widget.layout.fillsParent) {
      final ad = _request.ad;
      return ad == null ? AdSkeleton(layout: widget.layout) : AdWidget(ad: ad);
    }

    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      final height = NativeAdSizer.cached(widget.layout, width);
      if (height == null) {
        NativeAdSizer.measure(widget.layout, width).then((_) {
          if (mounted) setState(() {});
        });
      }
      final boxHeight = height ?? widget.layout.estimatedHeight;
      final ad = _request.ad;
      if (ad == null) return AdSkeleton(layout: widget.layout, height: boxHeight);
      return SizedBox(height: boxHeight, width: width, child: AdWidget(ad: ad));
    });
  }
}
