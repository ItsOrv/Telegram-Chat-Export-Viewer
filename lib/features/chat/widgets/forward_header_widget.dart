import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';

class ForwardHeaderWidget extends StatelessWidget {
  const ForwardHeaderWidget({super.key, required this.from, this.darkMode = false});

  final String from;
  final bool darkMode;

  @override
  Widget build(BuildContext context) {
    final tint = darkMode ? TelegramColors.linkDark : TelegramColors.link;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Forwarded message',
            style: TextStyle(color: tint, fontStyle: FontStyle.italic, fontSize: 13),
          ),
          Text(
            'From $from',
            style: TextStyle(color: tint, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
