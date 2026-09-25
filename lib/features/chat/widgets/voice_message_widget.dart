import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class VoiceMessageWidget extends StatefulWidget {
  const VoiceMessageWidget({super.key, required this.media});

  final MediaAttachment media;

  @override
  State<VoiceMessageWidget> createState() => _VoiceMessageWidgetState();
}

class _VoiceMessageWidgetState extends State<VoiceMessageWidget> {
  final _player = AudioPlayer();
  bool _ready = false;

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _ensureLoaded() async {
    if (_ready) return;
    final path = widget.media.path;
    if (path == null || !File(path).existsSync()) return;
    await _player.setFilePath(path);
    _ready = true;
  }

  Future<void> _toggle() async {
    await _ensureLoaded();
    if (!_ready) return;
    if (_player.playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
    setState(() {});
  }

  String _format(Duration d) {
    final m = d.inMinutes;
    final s = d.inSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.media.durationSeconds ?? 0;
    return StreamBuilder<Duration>(
      stream: _player.positionStream,
      builder: (context, snap) {
        final pos = snap.data ?? Duration.zero;
        final ratio = total == 0 ? 0.0 : (pos.inSeconds / total).clamp(0.0, 1.0);
        return SizedBox(
          width: 220,
          child: Row(
            children: [
              GestureDetector(
                onTap: _toggle,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: TelegramColors.appBar,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _player.playing ? Icons.pause : Icons.play_arrow,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomPaint(
                      size: const Size(double.infinity, 24),
                      painter: _WaveformPainter(progress: ratio),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      total == 0 ? _format(pos) : '${_format(pos)} / ${_format(Duration(seconds: total))}',
                      style: const TextStyle(fontSize: 11, color: TelegramColors.textSecondary),
                    )
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}

class _WaveformPainter extends CustomPainter {
  _WaveformPainter({required this.progress});
  final double progress;
  static final _rng = math.Random(7);
  static final _bars = List.generate(40, (i) => 0.3 + _rng.nextDouble() * 0.7);

  @override
  void paint(Canvas canvas, Size size) {
    final barW = size.width / _bars.length / 1.6;
    final gap = barW * 0.6;
    final played = (_bars.length * progress).toInt();

    final paintActive = Paint()..color = TelegramColors.appBar;
    final paintInactive = Paint()..color = TelegramColors.appBar.withValues(alpha: 0.35);

    for (var i = 0; i < _bars.length; i++) {
      final h = _bars[i] * size.height;
      final x = i * (barW + gap);
      final r = Rect.fromLTWH(x, (size.height - h) / 2, barW, h);
      canvas.drawRRect(
        RRect.fromRectAndRadius(r, const Radius.circular(2)),
        i <= played ? paintActive : paintInactive,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter old) => old.progress != progress;
}
