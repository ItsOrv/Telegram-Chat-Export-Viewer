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
