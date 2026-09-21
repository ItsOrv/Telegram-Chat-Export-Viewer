import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';

class ReplyPreviewWidget extends StatelessWidget {
  const ReplyPreviewWidget({
    super.key,
    required this.senderName,
    required this.preview,
    this.fromSelf = false,
    this.darkMode = false,
  });

  final String senderName;
