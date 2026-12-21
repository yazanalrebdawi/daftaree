import 'dart:async';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/voice_note_button.dart';

/// The sentence the owner types, plus the mic that records a session voice note.
class MovementNoteField extends StatefulWidget {
  const MovementNoteField({
    required this.controller,
    required this.onVoicePath,
    super.key,
  });

  final TextEditingController controller;
  final ValueChanged<String?> onVoicePath;

  @override
  State<MovementNoteField> createState() => _MovementNoteFieldState();
}

class _MovementNoteFieldState extends State<MovementNoteField> {
  final _recorder = AudioRecorder();
  var _recording = false;
  String? _voicePath;

  Future<void> _toggleRecording() async {
    if (_recording) {
      final path = await _recorder.stop();
      if (!mounted) return;
      setState(() {
        _recording = false;
        _voicePath = path;
      });
      widget.onVoicePath(path);
      return;
    }

    final allowed = await _recorder.hasPermission();
    if (!allowed || !mounted) return;

    final directory = await getTemporaryDirectory();
    final path =
        '${directory.path}/daftare-${DateTime.now().millisecondsSinceEpoch}.m4a';
    try {
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: path,
      );
    } catch (_) {
      return;
    }
    if (!mounted) return;
    setState(() => _recording = true);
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
                onTap: _toggleRecording,
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _recording
                        ? AppColors.accentTint
                        : AppColors.primaryTint,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _recording ? Icons.stop_rounded : Icons.mic_none,
                    color: _recording ? AppColors.accent : AppColors.primary,
                    size: UISize.iconSm,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (_voicePath != null && !_recording) ...[
                VoiceNoteButton(path: _voicePath!),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  _recording
                      ? AppStrings.movementStopRecording
                      : AppStrings.movementRecordVoice,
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
    unawaited(_recorder.dispose());
    super.dispose();
  }
}
