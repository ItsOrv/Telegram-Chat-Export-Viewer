import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../data/models/contact_info.dart';

class PollMessageWidget extends StatelessWidget {
  const PollMessageWidget({super.key, required this.poll});

  final PollInfo poll;

  @override
  Widget build(BuildContext context) {
    final total = poll.totalVoters == 0 ? 1 : poll.totalVoters;
    return Container(
      constraints: const BoxConstraints(maxWidth: 260),
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            poll.question,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
          ),
          const SizedBox(height: 4),
          Text(
            poll.closed ? 'Final results' : 'Anonymous Poll',
            style: const TextStyle(fontSize: 12, color: TelegramColors.textSecondary),
          ),
          const SizedBox(height: 10),
          ...poll.answers.map((a) {
            final percent = (a.voters / total * 100).round();
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(width: 36, child: Text('$percent%', style: const TextStyle(fontWeight: FontWeight.w500))),
                      Expanded(child: Text(a.text)),
                      if (a.chosen)
                        const Icon(Icons.check_circle, color: TelegramColors.appBar, size: 16),
                    ],
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: a.voters / total,
                      color: TelegramColors.appBar,
                      backgroundColor: TelegramColors.divider,
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            );
          }),
          Text(
            '${poll.totalVoters} voted',
            style: const TextStyle(fontSize: 12, color: TelegramColors.textSecondary),
          )
        ],
      ),
    );
  }
}
