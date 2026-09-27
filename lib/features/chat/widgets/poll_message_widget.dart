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
