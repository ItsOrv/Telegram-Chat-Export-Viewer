import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';

class DateSeparatorWidget extends StatelessWidget {
  const DateSeparatorWidget({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 4),
          decoration: BoxDecoration(
            color: TelegramColors.dateChipOf(brightness),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            DateFormatter.dateSeparator(date),
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
