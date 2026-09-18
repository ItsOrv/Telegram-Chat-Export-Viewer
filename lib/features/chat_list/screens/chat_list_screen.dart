import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../import/bloc/import_bloc.dart';
import '../../import/screens/import_screen.dart';
import '../bloc/chat_list_bloc.dart';
import '../widgets/chat_list_tile.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ChatListBloc>().add(const ChatListLoadRequested());
  }

  void _openImportSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<ImportBloc>(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Material(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: const ImportScreen(standalone: true),
              ),
            ),
          ),
        );
      },
    ).whenComplete(() {
      context.read<ChatListBloc>().add(const ChatListLoadRequested());
      context.read<ImportBloc>().add(const ImportReset());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: BlocListener<ImportBloc, ImportState>(
        listenWhen: (prev, curr) =>
            prev.chatsImported != curr.chatsImported && curr.chatsImported > 0,
        listener: (context, _) {
          context.read<ChatListBloc>().add(const ChatListLoadRequested());
        },
        child: BlocBuilder<ChatListBloc, ChatListState>(
          builder: (context, state) {
            if (state.status == ChatListStatus.loading && state.chats.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.chats.isEmpty) {
              return _empty();
            }
            return ListView.separated(
              itemCount: state.chats.length,
              separatorBuilder: (_, __) => Padding(
                padding: const EdgeInsets.only(left: 78),
                child: Container(height: 0.5, color: TelegramColors.divider),
              ),
              itemBuilder: (context, i) {
                final chat = state.chats[i];
                return Dismissible(
                  key: ValueKey(chat.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (_) async => _confirmDelete(context, chat.name),
                  onDismissed: (_) => context
                      .read<ChatListBloc>()
                      .add(ChatListDeleteRequested(chat.id)),
                  child: ChatListTile(
                    chat: chat,
                    onTap: () => context.push('/chat/${chat.id}'),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: TelegramColors.appBar,
        onPressed: _openImportSheet,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context, String name) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
