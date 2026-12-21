import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:daftare/core/theme/ui.dart';

/// Plays the session voice note attached to a movement.
class VoiceNoteButton extends StatefulWidget {
  const VoiceNoteButton({
    required this.path,
    this.recordIcon = false,
    super.key,
  });

  final String path;

  /// A microphone in the circle, used on a movement item.
  final bool recordIcon;

  @override
  State<VoiceNoteButton> createState() => _VoiceNoteButtonState();
}

class _VoiceNoteButtonState extends State<VoiceNoteButton> {
  final _player = AudioPlayer();
  StreamSubscription<void>? _completed;
  var _playing = false;

  @override
  void initState() {
    super.initState();
    _completed = _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playing = false);
    });
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _player.stop();
      if (mounted) setState(() => _playing = false);
      return;
    }

    await _player.play(DeviceFileSource(widget.path));
    if (mounted) setState(() => _playing = true);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
        child: Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: AppColors.primaryTint,
            shape: BoxShape.circle,
          ),
          child: Icon(
            _playing
                ? Icons.stop_rounded
                : widget.recordIcon
                    ? Icons.mic_none_rounded
                    : Icons.play_arrow_rounded,
            color: AppColors.primary,
            size: UISize.iconSm,
          ),
        ),
    );
  }

  @override
  void dispose() {
    unawaited(_completed?.cancel());
    unawaited(_player.dispose());
    super.dispose();
  }
}
