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
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final chat = await widget.repo.chatById(widget.chatId);
      if (chat == null) {
        if (!mounted) return;
        setState(() => _error = 'Chat not found');
        return;
      }
      final photos = await widget.repo.photoPathsInChat(widget.chatId);
      if (!mounted) return;
      setState(() {
        _chat = chat;
        _photos = photos;
      });
    } catch (e, st) {
      debugPrint('Chat info load error: $e\n$st');
      if (!mounted) return;
      setState(() => _error = 'Could not load chat info:\n$e');
    }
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
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  _error!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TelegramColors.textPrimaryOf(brightness),
                  ),
                ),
              ),
            )
          : chat == null
          ? Center(
              child: CircularProgressIndicator(
                color: TelegramColors.accentOf(brightness),
              ),
            )
          : ListView(
              children: [
                _header(chat, brightness),
                const SizedBox(height: 8),
                _block(
                  brightness,
                  children: [
                    _row(brightness, Icons.label_outline_rounded, 'Type',
                        _typeLabel(chat.type)),
                    _row(brightness, Icons.numbers_rounded, 'Chat ID',
                        chat.id.toString()),
                    _row(brightness, Icons.message_outlined, 'Messages',
                        chat.messageCount.toString()),
                    if (chat.lastMessageDate != null)
                      _row(
                          brightness,
                          Icons.update_rounded,
                          'Last message',
                          DateFormatter.dateSeparator(chat.lastMessageDate!)),
                  ],
                ),
                const SizedBox(height: 12),
                _block(
                  brightness,
                  children: [
                    _actionTile(
                      brightness,
                      icon: Icons.insights_rounded,
                      title: 'Statistics',
                      subtitle: 'Trends senders and activity',
                      onTap: () => context.push('/chat/${chat.id}/stats'),
                    ),
                    _actionTile(
                      brightness,
                      icon: Icons.search_rounded,
                      title: 'Search in chat',
                      subtitle: 'Look through every message',
                      onTap: () => context.push('/search?chat=${chat.id}'),
                    ),
                  ],
                ),
                if (_photos.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _sectionLabel(brightness,
                      'Photos · ${_photos.length}'),
                  _photoGrid(brightness, chat.id),
                ],
                const SizedBox(height: 24),
              ],
            ),
    );
  }

  Widget _header(Chat chat, Brightness brightness) {
    return Container(
      color: TelegramColors.surfaceOf(brightness),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
      child: Row(
        children: [
          TelegramAvatar(
            name: chat.name,
            id: chat.id,
            size: 80,
            photoPath: chat.photoPath,
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  chat.name,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: TelegramColors.textPrimaryOf(brightness),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _typeLabel(chat.type),
                  style: TextStyle(
                    fontSize: 13,
                    color: TelegramColors.textSecondaryOf(brightness),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _block(Brightness brightness, {required List<Widget> children}) {
    return Container(
      color: TelegramColors.surfaceOf(brightness),
      child: Column(children: children),
    );
  }

  Widget _row(Brightness brightness, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: TelegramColors.textSecondaryOf(brightness), size: 22),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    color: TelegramColors.textPrimaryOf(brightness),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: TelegramColors.textSecondaryOf(brightness),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _actionTile(Brightness brightness,
      {required IconData icon,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Icon(icon,
                color: TelegramColors.accentOf(brightness), size: 22),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: TelegramColors.textPrimaryOf(brightness),
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: TelegramColors.textSecondaryOf(brightness),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded,
                color: TelegramColors.textSecondaryOf(brightness)),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(Brightness brightness, String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: TelegramColors.accentOf(brightness),
        ),
      ),
    );
  }

  Widget _photoGrid(Brightness brightness, int chatId) {
    return Container(
      color: TelegramColors.surfaceOf(brightness),
      padding: const EdgeInsets.all(4),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
        ),
        itemCount: _photos.length > 30 ? 30 : _photos.length,
        itemBuilder: (context, i) {
          final path = _photos[i];
          final exists = File(path).existsSync();
          if (!exists) {
            return Container(
              color: TelegramColors.textSecondaryOf(brightness)
                  .withValues(alpha: 0.1),
              child: Icon(Icons.broken_image_outlined,
                  color: TelegramColors.textSecondaryOf(brightness)),
            );
          }
          return GestureDetector(
            onTap: () => context.push(
                '/photo?path=${Uri.encodeQueryComponent(path)}&chat=$chatId'),
            child: Hero(
              tag: path,
              child: Image.file(File(path), fit: BoxFit.cover),
            ),
          );
        },
      ),
    );
  }
}
