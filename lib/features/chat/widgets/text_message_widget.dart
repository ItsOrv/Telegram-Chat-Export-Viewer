import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/theme/telegram_text_styles.dart';
import '../../../data/models/text_entity.dart';
import 'spoiler_text.dart';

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

  InlineSpan _spanFor(TextEntity e) {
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
        return WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: SpoilerText(text: e.text, style: base),
        );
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
        return TextSpan(text: e.text, style: base);
    }
  }

  bool _onlyEmoji(String text) {
    final t = text.trim();
    if (t.isEmpty) return false;
    final emojiPattern = RegExp(
      r'^[\u{1F1E6}-\u{1F1FF}\u{1F300}-\u{1F5FF}\u{1F600}-\u{1F64F}\u{1F680}-\u{1F6FF}\u{1F700}-\u{1F77F}\u{1F780}-\u{1F7FF}\u{1F800}-\u{1F8FF}\u{1F900}-\u{1F9FF}\u{1FA00}-\u{1FA6F}\u{1FA70}-\u{1FAFF}\u{2600}-\u{26FF}\u{2700}-\u{27BF}\s\u{200D}\u{FE0F}\u{20E3}]+$',
      unicode: true,
    );
    return emojiPattern.hasMatch(t);
  }

  TextDirection _direction(String text) {
    final rtl = RegExp(r'[֐-ࣿ܀-ݏ]');
    final ltr = RegExp(r'[A-Za-z]');
    for (final r in text.runes) {
      final ch = String.fromCharCode(r);
      if (rtl.hasMatch(ch)) return TextDirection.rtl;
      if (ltr.hasMatch(ch)) return TextDirection.ltr;
    }
    return TextDirection.ltr;
  }

  @override
  Widget build(BuildContext context) {
    if (entities.isEmpty) return const SizedBox.shrink();

    final fullText = entities.map((e) => e.text).join();
    if (_onlyEmoji(fullText) && fullText.runes.length <= 6) {
      return Text(
        fullText,
        style: const TextStyle(fontSize: 40, height: 1.1),
      );
    }

    return SelectableText.rich(
      TextSpan(children: entities.map(_spanFor).toList()),
      textDirection: _direction(fullText),
    );
  }
}
