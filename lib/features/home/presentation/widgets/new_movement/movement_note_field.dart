import 'dart:async';

import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/core/widgets/toast_notification.dart';

/// The sentence the owner types or says.
///
/// The mic turns speech into text on the phone (Android / iOS speech service,
/// Arabic). The text goes into the same field as typing, and when the owner
/// stops talking [onSpeechDone] runs, so the sentence is sent to
/// POST /api/parser/parse exactly like a typed one. No audio goes to the server.
class MovementNoteField extends StatefulWidget {
  const MovementNoteField({
    required this.controller,
    this.onSpeechDone,
    super.key,
  });

  final TextEditingController controller;

  /// Called with the final sentence when the speech ends.
  final VoidCallback? onSpeechDone;

  @override
  State<MovementNoteField> createState() => _MovementNoteFieldState();
}

class _MovementNoteFieldState extends State<MovementNoteField> {
  final _speech = SpeechToText();
  bool? _available; // null = not asked yet
  String? _localeId;
  var _listening = false;

  Future<bool> _init() async {
    if (_available != null) return _available!;
    // Asks for the microphone permission the first time.
    _available = await _speech.initialize(
      onStatus: _onStatus,
      onError: _onError,
    );
    if (_available!) _localeId = await _arabicLocale();
    return _available!;
  }

  /// Always Arabic, never the phone's default language (an English phone
  /// heard "بعت كيلو" as "bad girl").
  ///
  /// Syrian Arabic if the phone lists it, else any Arabic it lists, else
  /// 'ar_SY' anyway: on many Android phones locales() returns a short or
  /// empty list, but Google's speech service still accepts the language.
  Future<String> _arabicLocale() async {
    const syrian = 'ar_SY';
    List<LocaleName> locales;
    try {
      locales = await _speech.locales();
    } catch (_) {
      return syrian;
    }
    String? pick(bool Function(String id) test) {
      for (final locale in locales) {
        if (test(locale.localeId.toLowerCase())) return locale.localeId;
      }
      return null;
    }

    return pick((id) => id == 'ar_sy' || id == 'ar-sy') ??
        pick((id) => id.startsWith('ar')) ??
        syrian;
  }

  Future<void> _toggle() async {
    if (_listening) {
      await _speech.stop(); // the final result arrives through _onResult
      return;
    }
    if (!await _init()) {
      ToastificationUtil.error(AppStrings.movementSpeechUnavailable);
      return;
    }
    if (!mounted) return;
    setState(() => _listening = true);
    await _speech.listen(
      onResult: _onResult,
      localeId: _localeId,
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      listenOptions: SpeechListenOptions(
        partialResults: true,
        listenMode: ListenMode.dictation,
        cancelOnError: true,
      ),
    );
  }

  void _onResult(SpeechRecognitionResult result) {
    final text = result.recognizedWords;
    widget.controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    if (result.finalResult && text.trim().isNotEmpty) {
      widget.onSpeechDone?.call();
    }
  }

  void _onStatus(String status) {
    final listening = status == SpeechToText.listeningStatus;
    if (mounted && listening != _listening) {
      setState(() => _listening = listening);
    }
  }

  void _onError(SpeechRecognitionError error) {
    if (mounted) setState(() => _listening = false);
    if (error.errorMsg == 'error_permission' ||
        error.errorMsg == 'error_insufficient_permissions') {
      ToastificationUtil.error(AppStrings.movementMicDenied);
    }
    // error_no_match / error_speech_timeout: nothing was heard; the field stays
    // as it is and the owner can tap again or type.
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.pageGutter),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radius),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.movementNoteLabel,
            style: UI.typography.labelSmall.copyWith(color: AppColors.muted),
          ),
          TextField(
            controller: widget.controller,
            minLines: 1,
            maxLines: 3,
            style: UI.typography.bodyMedium,
            decoration: const InputDecoration(
              isDense: true,
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 8),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              GestureDetector(
                onTap: _toggle,
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _listening
                        ? AppColors.accentTint
                        : AppColors.primaryTint,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _listening ? Icons.stop_rounded : Icons.mic_none,
                    color: _listening ? AppColors.accent : AppColors.primary,
                    size: UISize.iconSm,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _listening
                      ? AppStrings.movementListening
                      : AppStrings.movementSpeakHint,
                  style:
                      UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    unawaited(_speech.cancel());
    super.dispose();
  }
}
