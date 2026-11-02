import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/message.dart';

Future<void> showMessageActions(BuildContext context, Message message) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (_) => _MessageActionsSheet(message: message),
  );
}

class _MessageActionsSheet extends StatelessWidget {
  const _MessageActionsSheet({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final text = message.plainText;
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Theme.of(context).bottomSheetTheme.backgroundColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _grabber(brightness),
            if (text.isNotEmpty)
              _row(context,
                  icon: Icons.copy_rounded,
                  label: 'Copy',
                  onTap: () async {
