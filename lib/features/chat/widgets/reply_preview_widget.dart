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
  final String preview;
  final bool fromSelf;
  final bool darkMode;

  @override
  Widget build(BuildContext context) {
    final tint = TelegramColors.replyBar;
    final textColor = darkMode ? TelegramColors.textPrimaryDark : TelegramColors.textPrimary;
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(width: 3, color: tint),
            const SizedBox(width: 8),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    senderName,
                    style: TelegramTextStyles.replyName.copyWith(color: tint),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    preview,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TelegramTextStyles.replyText.copyWith(color: textColor),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
