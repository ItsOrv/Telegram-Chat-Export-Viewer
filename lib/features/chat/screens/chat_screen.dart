import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/chat.dart';
import '../../../data/models/message.dart';
import '../../../shared/widgets/telegram_wallpaper.dart';
import '../bloc/chat_bloc.dart';
import '../widgets/chat_app_bar.dart';
import '../widgets/date_separator_widget.dart';
import '../widgets/message_bubble.dart';
import '../widgets/service_message_widget.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _scrollController = ScrollController();
  final Map<int, GlobalKey> _itemKeys = {};
  bool _showJumpToBottom = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final pos = _scrollController.position.pixels;
    if (pos >= _scrollController.position.maxScrollExtent - 400) {
      context.read<ChatBloc>().add(const ChatLoadMoreOlder());
    }
    final show = pos > 600;
    if (show != _showJumpToBottom) {
      setState(() => _showJumpToBottom = show);
    }
  }

  void _jumpToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _scrollToMessage(int messageId) async {
    final bloc = context.read<ChatBloc>();
    for (var attempts = 0; attempts < 20; attempts++) {
      final key = _itemKeys[messageId];
      if (key?.currentContext != null) {
        await Scrollable.ensureVisible(
          key!.currentContext!,
          duration: const Duration(milliseconds: 350),
          alignment: 0.4,
          curve: Curves.easeOutCubic,
        );
        bloc.add(ChatHighlightRequested(messageId));
        return;
      }
      if (bloc.state.reachedTop) break;
      bloc.add(const ChatLoadMoreOlder());
      await Future<void>.delayed(const Duration(milliseconds: 250));
      if (!mounted) return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Replied message not found')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return BlocBuilder<ChatBloc, ChatState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: TelegramColors.chatBackgroundOf(brightness),
          appBar: state.chat == null
              ? AppBar(title: const Text('Chat'))
              : ChatAppBar(chat: state.chat!),
          body: TelegramWallpaper(
            child: SafeArea(top: false, child: _buildBody(state, brightness)),
          ),
          floatingActionButton: AnimatedSlide(
            duration: const Duration(milliseconds: 220),
            offset: _showJumpToBottom ? Offset.zero : const Offset(0, 1.6),
            curve: Curves.easeOut,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 220),
              opacity: _showJumpToBottom ? 1 : 0,
              child: FloatingActionButton(
                heroTag: 'jumpBottom',
                mini: true,
                backgroundColor: TelegramColors.surfaceOf(brightness),
                foregroundColor: TelegramColors.textPrimaryOf(brightness),
                onPressed: _jumpToBottom,
                child: const Icon(Icons.keyboard_arrow_down_rounded),
              ),
            ),
          ),
        );
      },
    );
  }

  bool _isSelf(Message m, Chat chat, int? meId, String? meName) {
    if (meId != null && m.fromId != null) return m.fromId == meId;
    if (meName != null && m.fromName.isNotEmpty) return m.fromName == meName;
    if (chat.type == ChatType.savedMessages) return true;
    if (chat.type == ChatType.personal || chat.type == ChatType.bot) {
      if (m.fromId != null) return m.fromId != chat.id;
      if (m.fromName.isNotEmpty) return m.fromName != chat.name;
    }
    return false;
  }

  Widget _buildBody(ChatState state, Brightness brightness) {
    if (state.status == ChatStatus.loading && state.messages.isEmpty) {
      return Center(
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: TelegramColors.accentOf(brightness),
        ),
      );
    }
    if (state.status == ChatStatus.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            state.error ?? 'Failed to load chat',
            textAlign: TextAlign.center,
            style: TextStyle(color: TelegramColors.textSecondaryOf(brightness)),
          ),
        ),
      );
    }
    if (state.messages.isEmpty) {
      return Center(
        child: Text(
          'No messages',
          style: TextStyle(color: TelegramColors.textSecondaryOf(brightness)),
        ),
      );
    }

    final items = _buildItems(state.messages, state.chat!, state.meId, state.meName);

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      physics: const ClampingScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 6),
      scrollCacheExtent: 1200,
      addAutomaticKeepAlives: false,
      addRepaintBoundaries: true,
      itemCount: items.length + (state.loadingOlder ? 1 : 0),
      itemBuilder: (context, idx) {
        if (state.loadingOlder && idx == items.length) {
          return Padding(
            padding: const EdgeInsets.all(12),
            child: Center(
              child: SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: TelegramColors.accentOf(brightness),
                ),
              ),
            ),
          );
        }
        return items[idx];
      },
    );
  }

  List<Widget> _buildItems(List<Message> messages, Chat chat, int? meId, String? meName) {
    final widgets = <Widget>[];

    if (messages.isNotEmpty) {
      widgets.add(DateSeparatorWidget(date: messages.first.date));
    }

    for (var i = 0; i < messages.length; i++) {
      final m = messages[i];
      final prev = i > 0 ? messages[i - 1] : null;
      final next = i < messages.length - 1 ? messages[i + 1] : null;

      final key = _itemKeys.putIfAbsent(m.id, () => GlobalKey());

      if (m.isService) {
        widgets.add(KeyedSubtree(key: key, child: ServiceMessageWidget(message: m)));
      } else {
        final fromSelf = _isSelf(m, chat, meId, meName);
        bool sameSender(Message a, Message b) {
          if (a.fromId != null && b.fromId != null) return a.fromId == b.fromId;
          if (a.fromName.isNotEmpty && b.fromName.isNotEmpty) {
            return a.fromName == b.fromName;
          }
          return a.fromName.isEmpty && b.fromName.isEmpty;
        }

        final sameAsNext = next != null &&
            !next.isService &&
            sameSender(next, m) &&
            DateFormatter.sameDay(next.date, m.date);
        final sameAsPrev = prev != null &&
            !prev.isService &&
            sameSender(prev, m) &&
            DateFormatter.sameDay(prev.date, m.date);
        final blocState = context.read<ChatBloc>().state;
        final highlight = blocState.highlightMessageId == m.id;
        final replyTarget = m.replyToId != null
            ? blocState.replyTargets[m.replyToId]
            : null;
        widgets.add(KeyedSubtree(
          key: key,
          child: MessageBubble(
            message: m,
            fromSelf: fromSelf,
            showSender: !sameAsPrev && chat.isGroup,
            tail: !sameAsNext,
            highlight: highlight,
            replyTarget: replyTarget,
            onReplyTap: _scrollToMessage,
          ),
        ));
      }

      if (next != null && !DateFormatter.sameDay(m.date, next.date)) {
        widgets.add(DateSeparatorWidget(date: next.date));
      }
    }

    return widgets.reversed.toList();
  }
}
