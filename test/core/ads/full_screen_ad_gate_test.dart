import 'package:admob_base/core/ads/full_screen_ad_gate.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUp(FullScreenAdGate.resetForTesting);
  tearDown(FullScreenAdGate.resetForTesting);

  group('FullScreenAdGate', () {
    test('initial state is not showing and has elapsed any interval', () {
      expect(FullScreenAdGate.isShowing, isFalse);
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(seconds: 60)), isTrue);
    });

    test('onShown marks fullscreen ad as showing to prevent overlap', () {
      FullScreenAdGate.onShown();
      expect(FullScreenAdGate.isShowing, isTrue);
    });

    test('onDismissed clears showing flag and enforces cooldown interval', () {
      FullScreenAdGate.onShown();
      FullScreenAdGate.onDismissed();

      expect(FullScreenAdGate.isShowing, isFalse);

      FullScreenAdGate.debugElapsedOverride = const Duration(seconds: 5);
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(seconds: 10)), isFalse);

      FullScreenAdGate.debugElapsedOverride = const Duration(seconds: 10);
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(seconds: 10)), isTrue);

      FullScreenAdGate.debugElapsedOverride = const Duration(seconds: 15);
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(seconds: 10)), isTrue);
    });

    test('measures real elapsed time after onDismissed', () async {
      FullScreenAdGate.onDismissed();
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(seconds: 5)), isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(FullScreenAdGate.hasElapsedSinceLastDismiss(const Duration(milliseconds: 15)), isTrue);
    });
  });
}
