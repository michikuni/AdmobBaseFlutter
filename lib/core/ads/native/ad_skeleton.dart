import 'package:flutter/material.dart';

import 'native_layout.dart';

/// Skeleton shimmer giữ chỗ lúc ad đang load, đúng chiều cao ad thật.
class AdSkeleton extends StatefulWidget {
  const AdSkeleton({super.key, required this.layout, this.height});

  final NativeLayout layout;

  /// null = cao theo cha (layout full).
  final double? height;

  @override
  State<AdSkeleton> createState() => _AdSkeletonState();
}

class _AdSkeletonState extends State<AdSkeleton> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
    ..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).colorScheme.surfaceContainerHighest;
    final highlight = Theme.of(context).colorScheme.surface;
    final hasMedia = widget.layout.kind != NativeLayoutKind.small;

    Widget block({double? width, double height = 12, double radius = 4}) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(color: base, borderRadius: BorderRadius.circular(radius)),
        );

    // Layout thấp (small): 1 hàng icon - text - CTA, khỏi tràn
    final compact = widget.height != null && widget.height! < 150;
    final content = compact
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              block(width: 36, height: 36, radius: 8),
              const SizedBox(width: 10),
              Expanded(
                child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                  block(width: 120),
                  const SizedBox(height: 6),
                  block(),
                ]),
              ),
              const SizedBox(width: 10),
              block(width: 70, height: 32, radius: 16),
            ]),
          )
        : Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            block(width: 40, height: 40, radius: 8),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                block(width: 140),
                const SizedBox(height: 6),
                block(),
              ]),
            ),
          ]),
          if (hasMedia) ...[
            const SizedBox(height: 10),
            Expanded(child: block(height: double.infinity, radius: 8)),
          ] else
            const Spacer(),
          const SizedBox(height: 10),
          block(height: 36, radius: 18),
        ],
      ),
    );

    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) => ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (rect) => LinearGradient(
            colors: [base, highlight, base],
            stops: const [0.1, 0.5, 0.9],
            begin: Alignment(-1.5 + 3 * _controller.value, 0),
            end: Alignment(-0.5 + 3 * _controller.value, 0),
          ).createShader(rect),
          child: child,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(color: base),
            borderRadius: BorderRadius.circular(10),
          ),
          child: content,
        ),
      ),
    );
  }
}
