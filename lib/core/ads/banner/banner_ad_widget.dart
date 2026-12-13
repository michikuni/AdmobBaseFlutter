import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../ads_master.dart';
import '../fullscreen/ad_revenue.dart';

/// Adaptive anchored banner: shimmer giữ chỗ lúc load, collapse khi fail.
class BannerAdWidget extends StatelessWidget {
  const BannerAdWidget({super.key, required this.adUnitId});

  final String? adUnitId;

  @override
  Widget build(BuildContext context) {
    final id = adUnitId;
    if (!context.watch<AdsMaster>().state || id == null) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) => _BannerHost(key: ValueKey(id), adUnitId: id, width: constraints.maxWidth),
    );
  }
}

class _BannerHost extends StatefulWidget {
  const _BannerHost({super.key, required this.adUnitId, required this.width});

  final String adUnitId;
  final double width;

  @override
  State<_BannerHost> createState() => _BannerHostState();
}

class _BannerHostState extends State<_BannerHost> {
  BannerAd? _ad;
  AdSize? _size;
  bool _loaded = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(widget.width.truncate());
    if (!mounted || size == null) return;
    setState(() => _size = size);
    _ad = BannerAd(
      adUnitId: widget.adUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) => mounted ? setState(() => _loaded = true) : null,
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
          if (mounted) setState(() => _failed = true);
        },
        onPaidEvent: logRevenue('banner', widget.adUnitId),
      ),
    )..load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = _size;
    if (_failed || size == null) return const SizedBox.shrink();
    return SizedBox(
      width: size.width.toDouble(),
      height: size.height.toDouble(),
      child: _loaded
          ? AdWidget(ad: _ad!)
          : ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest),
    );
  }
}
