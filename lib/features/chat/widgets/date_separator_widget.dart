import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../core/utils/date_formatter.dart';

class DateSeparatorWidget extends StatelessWidget {
  const DateSeparatorWidget({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: TelegramColors.dateChip,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            DateFormatter.dateSeparator(date),
            style: TelegramTextStyles.dateChip,
          ),
        ),
      ),
    );
  }
}
