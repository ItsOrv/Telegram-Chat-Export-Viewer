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
        setState(() => _error = 'Chat not found. Please re-import the chat.');
        return;
      }
      final stats = await widget.repo.chatStats(widget.chatId);
      if (!mounted) return;
      setState(() {
        _stats = stats;
        _chat = chat;
      });
    } catch (e, st) {
      debugPrint('Stats load error: $e\n$st');
      if (!mounted) return;
      setState(() => _error = 'Could not compute statistics:\n$e');
    }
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
      body: _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline_rounded,
                        size: 48,
                        color: TelegramColors.textSecondaryOf(brightness)),
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: TelegramColors.textPrimaryOf(brightness),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : _stats == null || _chat == null
          ? Center(
              child: CircularProgressIndicator(
                color: TelegramColors.accentOf(brightness),
              ),
            )
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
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
                const SizedBox(height: 12),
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
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: TelegramColors.accentOf(brightness)
                    .withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'From ${DateFormatter.dateSeparator(s.first!)} to ${DateFormatter.dateSeparator(s.last!)}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: TelegramColors.accentOf(brightness),
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _mediaBreakdown(Brightness brightness) {
    final s = _stats!;
    final items = <_MediaItem>[
      _MediaItem('Photos', s.photoCount, Icons.image_outlined,
          const Color(0xFFE17076)),
      _MediaItem('Videos', s.videoCount, Icons.movie_outlined,
          const Color(0xFFEDA86C)),
      _MediaItem('Voice', s.voiceCount, Icons.mic_outlined,
          const Color(0xFFA695E7)),
      _MediaItem('Stickers', s.stickerCount, Icons.emoji_emotions_outlined,
          const Color(0xFF7BC862)),
      _MediaItem('Files', s.fileCount, Icons.insert_drive_file_outlined,
          const Color(0xFF65AADD)),
      _MediaItem(
          'Links', s.linkCount, Icons.link_rounded, const Color(0xFF6EC9CB)),
    ];
    return _card(
      brightness,
      title: 'Content',
      child: Wrap(
        spacing: 16,
        runSpacing: 14,
        children: items.map((m) {
          return SizedBox(
            width: (MediaQuery.of(context).size.width - 80) / 3,
            child: Column(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: m.color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(m.icon, color: m.color, size: 22),
                ),
                const SizedBox(height: 6),
                Text(
                  '${m.count}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: TelegramColors.textPrimaryOf(brightness),
                  ),
                ),
                Text(
                  m.label,
                  style: TextStyle(
                    fontSize: 11,
                    color: TelegramColors.textSecondaryOf(brightness),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _hourHeatmap(Brightness brightness) {
    final s = _stats!;
    final maxHour = s.hourCounts.fold<int>(0, (a, b) => a > b ? a : b);
    return _card(
      brightness,
      title: 'Activity by hour',
      child: Column(
        children: [
          SizedBox(
            height: 110,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(24, (i) {
                final v = s.hourCounts[i];
                final ratio = maxHour == 0 ? 0.0 : v / maxHour;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 1.5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        FractionallySizedBox(
                          heightFactor: ratio.clamp(0.02, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: TelegramColors.accentOf(brightness)
                                  .withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              _hourLabel('0', brightness),
              const Spacer(),
              _hourLabel('6', brightness),
              const Spacer(),
              _hourLabel('12', brightness),
              const Spacer(),
              _hourLabel('18', brightness),
              const Spacer(),
              _hourLabel('23', brightness),
            ],
          )
        ],
      ),
    );
  }

  Widget _hourLabel(String h, Brightness brightness) => Text(
        h,
        style: TextStyle(
          fontSize: 10,
          color: TelegramColors.textSecondaryOf(brightness),
        ),
      );

  Widget _monthHistogram(Brightness brightness) {
    final s = _stats!;
    if (s.monthCounts.isEmpty) return const SizedBox.shrink();
    final entries = s.monthCounts.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final max = entries.fold<int>(0, (a, e) => a > e.value ? a : e.value);
    return _card(
      brightness,
      title: 'Messages over time',
      child: SizedBox(
        height: 110,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: entries.map((e) {
            final ratio = e.value / max;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 1.5),
                child: FractionallySizedBox(
                  heightFactor: ratio.clamp(0.02, 1.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: TelegramColors.accentOf(brightness)
                          .withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _topSenders(Brightness brightness) {
    final s = _stats!;
    final senders = s.topSenders;
    if (senders.isEmpty) return const SizedBox.shrink();
    final max = senders.first.value;
    return _card(
      brightness,
      title: 'Top senders',
      child: Column(
        children: senders.map((entry) {
          final ratio = entry.value / max;
          final color = TelegramAvatarColors.flatFor(entry.key.hashCode);
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        entry.key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: TelegramColors.textPrimaryOf(brightness),
                        ),
                      ),
                    ),
                    Text(
                      '${entry.value}',
                      style: TextStyle(
                        fontSize: 13,
                        color: TelegramColors.textSecondaryOf(brightness),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(3),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 6,
                    color: color,
                    backgroundColor: color.withValues(alpha: 0.15),
                  ),
                )
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _metric(Brightness brightness, String value, String label) => Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: TelegramColors.textPrimaryOf(brightness),
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: TelegramColors.textSecondaryOf(brightness),
            ),
          ),
        ],
      );

  Widget _card(Brightness brightness,
      {required String title, required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TelegramColors.surfaceOf(brightness),
        borderRadius: BorderRadius.circular(14),
        boxShadow: brightness == Brightness.light
            ? const [
                BoxShadow(
                  color: Color(0x12000000),
                  blurRadius: 4,
                  offset: Offset(0, 1),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
              color: TelegramColors.accentOf(brightness),
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _MediaItem {
  final String label;
  final int count;
  final IconData icon;
  final Color color;
  _MediaItem(this.label, this.count, this.icon, this.color);
}
