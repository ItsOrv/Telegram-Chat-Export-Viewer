import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/media_attachment.dart';

class VideoMessageWidget extends StatelessWidget {
  const VideoMessageWidget({super.key, required this.media, this.animated = false});

  final MediaAttachment media;
  final bool animated;

  String _duration() {
    final s = media.durationSeconds ?? 0;
    final m = s ~/ 60;
    final r = s % 60;
    return '$m:${r.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final path = media.path;
    final thumb = media.thumbnail;
