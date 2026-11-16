import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/chat.dart';
import '../../../data/repositories/chat_repository.dart';
import '../../../shared/widgets/telegram_avatar.dart';

class ChatInfoScreen extends StatefulWidget {
  const ChatInfoScreen({super.key, required this.chatId, required this.repo});

  final int chatId;
  final ChatRepository repo;

  @override
  State<ChatInfoScreen> createState() => _ChatInfoScreenState();
}

class _ChatInfoScreenState extends State<ChatInfoScreen> {
  Chat? _chat;
  List<String> _photos = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final chat = await widget.repo.chatById(widget.chatId);
    final photos = await widget.repo.photoPathsInChat(widget.chatId);
    if (!mounted) return;
    setState(() {
      _chat = chat;
      _photos = photos;
    });
  }

  String _typeLabel(ChatType t) {
    switch (t) {
      case ChatType.personal:
        return 'Personal chat';
      case ChatType.bot:
        return 'Bot';
      case ChatType.privateGroup:
        return 'Private group';
      case ChatType.privateSupergroup:
        return 'Private supergroup';
      case ChatType.publicSupergroup:
        return 'Public supergroup';
      case ChatType.privateChannel:
        return 'Private channel';
      case ChatType.publicChannel:
        return 'Public channel';
      case ChatType.savedMessages:
        return 'Saved messages';
      case ChatType.unknown:
        return 'Imported chat';
    }
  }

  @override
  Widget build(BuildContext context) {
    final chat = _chat;
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      backgroundColor: TelegramColors.chatBackgroundOf(brightness),
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Chat info'),
        ),
      ),
      body: chat == null
