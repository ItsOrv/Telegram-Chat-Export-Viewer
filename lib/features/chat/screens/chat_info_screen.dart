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
