import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../../core/locale/app_language.dart';
import '../choose_language_cubit.dart';
import 'language_applying_overlay.dart';
import 'language_continue_button.dart';
import 'language_row.dart';

/// Danh sách chọn ngôn ngữ kèm bàn tay gợi ý, nút Continue nổi và overlay Applying.
class LanguagePicker extends StatefulWidget {
  const LanguagePicker({
    super.key,
    required this.languages,
    required this.state,
    required this.tapHintCode,
    required this.onSelect,
    required this.onContinue,
  });

  final List<AppLanguage> languages;
  final ChooseLanguageState state;
  final String? tapHintCode;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;

  @override
  State<LanguagePicker> createState() => _LanguagePickerState();
}

class _LanguagePickerState extends State<LanguagePicker> {
  /// Chừa chỗ cuối list cho nút Continue nổi phía trên ad.
  static const _continueAreaHeight = 74.0;
  static const _tapHintSize = 100.0;

  final _stackKey = GlobalKey();
  final _radioKey = GlobalKey();
  Offset? _hintCenter;

  /// Bàn tay gợi ý vẽ ở lớp trên cùng (không bị dòng dưới che), tâm đặt đúng tâm radio.
  void _updateHintPosition() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final radio = _radioKey.currentContext?.findRenderObject() as RenderBox?;
      final stack = _stackKey.currentContext?.findRenderObject() as RenderBox?;
      Offset? center;
      if (radio != null && stack != null && radio.attached) {
        center = radio.localToGlobal(radio.size.center(Offset.zero), ancestor: stack);
      }
      if (center != _hintCenter) setState(() => _hintCenter = center);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final phase = state.phase;
    final showHint = widget.tapHintCode != null;
    if (showHint) _updateHintPosition();
    final isPickable = phase == ChoosePhase.pick || phase == ChoosePhase.picked;

    return Stack(
      key: _stackKey,
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (_) {
            if (showHint) _updateHintPosition();
            return false;
          },
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: _continueAreaHeight),
            itemCount: widget.languages.length,
            itemBuilder: (context, index) {
              final language = widget.languages[index];
              return LanguageRow(
                language: language,
                selected: language.code == state.selectedCode,
                enabled: isPickable,
                grayscaleFlag: phase == ChoosePhase.loading,
                radioKey: language.code == widget.tapHintCode ? _radioKey : null,
                onTap: () => widget.onSelect(language.code),
              );
            },
          ),
        ),
        if (showHint && _hintCenter != null)
          Positioned(
            left: _hintCenter!.dx - _tapHintSize / 2,
            top: _hintCenter!.dy - _tapHintSize / 2,
            child: IgnorePointer(
              child: Lottie.asset('assets/lottie/click_language.json', width: _tapHintSize, height: _tapHintSize),
            ),
          ),
        // Nút nổi trên list, không chiếm chỗ của list hay ad: hiện ra không làm ad xê dịch
        LanguageContinueButton(
          visible: phase == ChoosePhase.picked && state.canContinue,
          onPressed: widget.onContinue,
        ),
        if (phase == ChoosePhase.applying) const Positioned.fill(child: LanguageApplyingOverlay()),
      ],
    );
  }
}
