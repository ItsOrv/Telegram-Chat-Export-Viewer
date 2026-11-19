import 'package:flutter/material.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/utils/telegram_avatar_colors.dart';
import '../../../data/models/chat.dart';
import '../../../data/models/chat_stats.dart';
import '../../../data/repositories/chat_repository.dart';

class ChatStatsScreen extends StatefulWidget {
  const ChatStatsScreen({super.key, required this.chatId, required this.repo});

  final int chatId;
  final ChatRepository repo;

  @override
  State<ChatStatsScreen> createState() => _ChatStatsScreenState();
}

class _ChatStatsScreenState extends State<ChatStatsScreen> {
  ChatStats? _stats;
  Chat? _chat;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final stats = await widget.repo.chatStats(widget.chatId);
    final chat = await widget.repo.chatById(widget.chatId);
    if (!mounted) return;
    setState(() {
      _stats = stats;
      _chat = chat;
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      backgroundColor: TelegramColors.chatBackgroundOf(brightness),
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Statistics'),
        ),
      ),
      body: _stats == null || _chat == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _summary(brightness),
                const SizedBox(height: 12),
                _mediaBreakdown(brightness),
                const SizedBox(height: 12),
                _hourHeatmap(brightness),
                const SizedBox(height: 12),
                _monthHistogram(brightness),
                const SizedBox(height: 12),
                _topSenders(brightness),
              ],
            ),
    );
  }

  Widget _summary(Brightness brightness) {
    final s = _stats!;
    final chat = _chat!;
    final span = s.span;
    final spanLabel = span == null
        ? '—'
        : span.inDays > 365
            ? '${(span.inDays / 365).toStringAsFixed(1)} years'
            : span.inDays > 30
                ? '${(span.inDays / 30).toStringAsFixed(1)} months'
                : '${span.inDays} days';
    return _card(
      brightness,
      title: chat.name,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _metric(brightness, '${s.totalMessages}', 'Messages')),
              Expanded(child: _metric(brightness, spanLabel, 'Span')),
              Expanded(
                  child: _metric(
                      brightness,
                      s.avgMessagesPerDay.toStringAsFixed(1),
                      'Per day')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child:
                      _metric(brightness, '${s.charCount}', 'Characters')),
              Expanded(child: _metric(brightness, '${s.replyCount}', 'Replies')),
              Expanded(
                  child: _metric(brightness, '${s.forwardCount}', 'Forwards')),
            ],
          ),
          if (s.first != null && s.last != null) ...[
