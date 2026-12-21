import 'dart:async';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:daftare/core/constants/app_sizes.dart';
import 'package:daftare/core/constants/app_strings.dart';
import 'package:daftare/core/theme/ui.dart';
import 'package:daftare/features/home/presentation/widgets/new_movement/voice_note_button.dart';

/// Plays, deletes, or replaces the voice note on an edited movement.
class EditVoiceNote extends StatefulWidget {
  const EditVoiceNote({
    required this.voicePath,
    required this.onChanged,
    super.key,
  });

  final String? voicePath;
  final ValueChanged<String?> onChanged;

  @override
  State<EditVoiceNote> createState() => _EditVoiceNoteState();
}

class _EditVoiceNoteState extends State<EditVoiceNote> {
  final _recorder = AudioRecorder();
  var _recording = false;

  Future<void> _toggleRecording() async {
    if (_recording) {
      final path = await _recorder.stop();
      if (!mounted) return;
      setState(() => _recording = false);
      widget.onChanged(path);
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
    final path = widget.voicePath;
    final hint = _recording
        ? AppStrings.movementStopRecording
        : path == null
            ? AppStrings.movementRecordVoice
            : AppStrings.movementRecordNewVoice;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.movementVoiceLabel,
          style: UI.typography.labelMedium.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSizes.radius),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              if (path != null && !_recording) ...[
                VoiceNoteButton(key: ValueKey(path), path: path),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  hint,
                  style:
                      UI.typography.bodySmall.copyWith(color: AppColors.muted),
                ),
              ),
              if (path != null && !_recording) ...[
                GestureDetector(
                  onTap: () => widget.onChanged(null),
                  child: Semantics(
                    label: AppStrings.movementDeleteVoice,
                    button: true,
                    child: const Icon(
                      Icons.delete_outline,
                      color: AppColors.accent,
                      size: UISize.iconMd,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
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
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    unawaited(_recorder.dispose());
    super.dispose();
  }
}
