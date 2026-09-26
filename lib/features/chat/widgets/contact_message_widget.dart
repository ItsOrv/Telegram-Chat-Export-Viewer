import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/telegram_avatar_colors.dart';
import '../../../data/models/contact_info.dart';
import '../../../shared/widgets/telegram_avatar.dart';

class ContactMessageWidget extends StatelessWidget {
  const ContactMessageWidget({super.key, required this.contact});

  final ContactInfo contact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 240),
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          TelegramAvatar(name: contact.fullName, id: contact.fullName.hashCode, size: 44),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  contact.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                ),
                if (contact.phoneNumber != null)
                  Text(
                    contact.phoneNumber!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: TelegramColors.textSecondary,
                    ),
                  )
              ],
            ),
          )
        ],
      ),
    );
  }
}
