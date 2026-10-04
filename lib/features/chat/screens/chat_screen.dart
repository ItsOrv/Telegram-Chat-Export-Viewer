import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../data/models/message.dart';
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
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      context.read<ChatBloc>().add(const ChatLoadMoreOlder());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChatBloc, ChatState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: TelegramColors.chatBackground,
          appBar: state.chat == null
              ? AppBar(
                  leading: const BackButton(),
                  title: const Text('Chat'),
                )
              : ChatAppBar(chat: state.chat!),
          body: _buildBody(state),
        );
      },
    );
  }

  Widget _buildBody(ChatState state) {
    if (state.status == ChatStatus.loading && state.messages.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.status == ChatStatus.error) {
      return Center(child: Text(state.error ?? 'Failed to load'));
    }
    if (state.messages.isEmpty) {
      return const Center(child: Text('No messages'));
    }

    final items = _buildItems(state.messages);

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      itemCount: items.length + (state.loadingOlder ? 1 : 0),
      itemBuilder: (context, idx) {
        if (idx == items.length) {
