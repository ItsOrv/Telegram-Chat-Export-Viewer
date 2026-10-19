import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../shared/widgets/telegram_empty_state.dart';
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
    final size = MediaQuery.of(context).size;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      barrierColor: Colors.black54,
      builder: (_) {
        return BlocProvider.value(
          value: context.read<ImportBloc>(),
          child: SizedBox(
            height: size.height * 0.6,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Material(
                color: Theme.of(context).bottomSheetTheme.backgroundColor,
                child: Column(
                  children: [
                    _grabber(context),
                    const Expanded(child: ImportScreen(standalone: true)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ).whenComplete(() {
      if (!mounted) return;
      context.read<ChatListBloc>().add(const ChatListLoadRequested());
      context.read<ImportBloc>().add(const ImportReset());
    });
  }

  Widget _grabber(BuildContext context) {
    final color = TelegramColors.textSecondaryOf(Theme.of(context).brightness);
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      child: Container(
        width: 36,
        height: 4,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return Scaffold(
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Text('Chats'),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded),
            onPressed: () => context.push('/search'),
          ),
          const SizedBox(width: 4),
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
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: TelegramColors.accentOf(brightness),
                ),
              );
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
        title: Text('Delete $name?'),
        content: const Text('All imported messages for this chat will be removed.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Widget _empty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.chat_bubble_outline, size: 64, color: TelegramColors.textSecondary),
            SizedBox(height: 16),
            Text(
              'No chats yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 8),
            Text(
              'Tap the + button to import your first Telegram export.',
              textAlign: TextAlign.center,
              style: TextStyle(color: TelegramColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
