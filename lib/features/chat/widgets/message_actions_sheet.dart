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
                    await Clipboard.setData(ClipboardData(text: text));
                    if (!context.mounted) return;
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Copied to clipboard')),
                    );
                  }),
            if (text.isNotEmpty)
              _row(context,
                  icon: Icons.share_rounded,
                  label: 'Share',
                  onTap: () async {
                    await SharePlus.instance.share(ShareParams(text: text));
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  }),
            _row(context,
                icon: Icons.info_outline_rounded,
                label: 'Message details',
                onTap: () {
                  Navigator.pop(context);
                  _showDetails(context);
                }),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  Widget _grabber(Brightness b) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: TelegramColors.textSecondaryOf(b).withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      );

  Widget _row(BuildContext context,
      {required IconData icon,
      required String label,
      required VoidCallback onTap}) {
    final brightness = Theme.of(context).brightness;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            Icon(icon, color: TelegramColors.textSecondaryOf(brightness), size: 22),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                color: TelegramColors.textPrimaryOf(brightness),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDetails(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Message details'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detail('ID', message.id.toString(), brightness),
            _detail('Date', DateFormatter.dateSeparator(message.date), brightness),
            _detail('Time', DateFormatter.messageTime(message.date), brightness),
            if (message.editedDate != null)
              _detail(
                  'Edited',
                  '${DateFormatter.dateSeparator(message.editedDate!)} ${DateFormatter.messageTime(message.editedDate!)}',
                  brightness),
            if (message.fromName.isNotEmpty)
              _detail('From', message.fromName, brightness),
            if (message.fromId != null)
              _detail('User ID', message.fromId.toString(), brightness),
            if (message.replyToId != null)
              _detail('Reply to', message.replyToId.toString(), brightness),
            if (message.forwardedFrom != null)
              _detail('Forwarded from', message.forwardedFrom!, brightness),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CLOSE'),
          )
        ],
      ),
    );
  }

  Widget _detail(String label, String value, Brightness b) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: '$label: ',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: TelegramColors.textPrimaryOf(b),
                  fontSize: 14,
                ),
              ),
              TextSpan(
                text: value,
                style: TextStyle(
                  color: TelegramColors.textPrimaryOf(b),
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      );
}
