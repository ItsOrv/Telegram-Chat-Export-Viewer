import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../data/models/text_entity.dart';

class TextMessageWidget extends StatelessWidget {
  const TextMessageWidget({
    super.key,
    required this.entities,
    required this.fromSelf,
    this.darkMode = false,
  });

  final List<TextEntity> entities;
  final bool fromSelf;
  final bool darkMode;

  Color get _textColor =>
      darkMode ? TelegramColors.textPrimaryDark : TelegramColors.textPrimary;

  Color get _linkColor =>
      darkMode ? TelegramColors.linkDark : TelegramColors.link;

  TextSpan _spanFor(TextEntity e) {
    final base = TelegramTextStyles.body.copyWith(color: _textColor);
    switch (e.type) {
      case EntityType.bold:
        return TextSpan(text: e.text, style: base.copyWith(fontWeight: FontWeight.bold));
      case EntityType.italic:
        return TextSpan(text: e.text, style: base.copyWith(fontStyle: FontStyle.italic));
      case EntityType.underline:
        return TextSpan(text: e.text, style: base.copyWith(decoration: TextDecoration.underline));
      case EntityType.strikethrough:
        return TextSpan(text: e.text, style: base.copyWith(decoration: TextDecoration.lineThrough));
      case EntityType.code:
        return TextSpan(text: e.text, style: TelegramTextStyles.code.copyWith(color: _textColor, backgroundColor: _textColor.withValues(alpha: 0.08)));
      case EntityType.pre:
        return TextSpan(text: e.text, style: TelegramTextStyles.code.copyWith(color: _textColor));
      case EntityType.spoiler:
        return TextSpan(text: e.text, style: base.copyWith(backgroundColor: _textColor.withValues(alpha: 0.5), color: Colors.transparent));
      case EntityType.link:
      case EntityType.textLink:
        final href = e.href ?? e.text;
        return TextSpan(
          text: e.text,
          style: base.copyWith(color: _linkColor),
          recognizer: TapGestureRecognizer()
            ..onTap = () async {
              final uri = Uri.tryParse(href);
              if (uri == null) return;
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
        );
      case EntityType.mention:
      case EntityType.mentionName:
      case EntityType.hashtag:
      case EntityType.cashtag:
      case EntityType.botCommand:
      case EntityType.bankCard:
        return TextSpan(text: e.text, style: base.copyWith(color: _linkColor));
      case EntityType.email:
        return TextSpan(
          text: e.text,
          style: base.copyWith(color: _linkColor),
          recognizer: TapGestureRecognizer()
            ..onTap = () async {
              final uri = Uri.parse('mailto:${e.text}');
              if (await canLaunchUrl(uri)) await launchUrl(uri);
            },
        );
      case EntityType.phone:
        return TextSpan(
          text: e.text,
          style: base.copyWith(color: _linkColor),
          recognizer: TapGestureRecognizer()
            ..onTap = () async {
              final uri = Uri.parse('tel:${e.text.replaceAll(RegExp(r"\s"), "")}');
              if (await canLaunchUrl(uri)) await launchUrl(uri);
            },
        );
      case EntityType.blockquote:
      case EntityType.customEmoji:
      case EntityType.plain:
