class ChatStats {
  final int totalMessages;
  final int textMessages;
  final int serviceMessages;
  final int photoCount;
  final int videoCount;
  final int voiceCount;
  final int stickerCount;
  final int fileCount;
  final int linkCount;
  final int replyCount;
  final int forwardCount;
  final int editedCount;
  final int charCount;
  final DateTime? first;
  final DateTime? last;
  final Map<String, int> senderCounts;
  final List<int> hourCounts;
  final Map<String, int> monthCounts;

  const ChatStats({
    required this.totalMessages,
    required this.textMessages,
    required this.serviceMessages,
    required this.photoCount,
    required this.videoCount,
    required this.voiceCount,
    required this.stickerCount,
    required this.fileCount,
    required this.linkCount,
    required this.replyCount,
    required this.forwardCount,
    required this.editedCount,
    required this.charCount,
    required this.first,
    required this.last,
    required this.senderCounts,
    required this.hourCounts,
    required this.monthCounts,
  });

  List<MapEntry<String, int>> get topSenders {
    final entries = senderCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return entries.take(8).toList();
  }

  Duration? get span {
    if (first == null || last == null) return null;
    return last!.difference(first!);
  }

  double get avgMessagesPerDay {
    final s = span;
    if (s == null || s.inDays == 0) return totalMessages.toDouble();
    return totalMessages / (s.inDays + 1);
  }
}
