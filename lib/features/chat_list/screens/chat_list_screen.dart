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
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            onSelected: (value) {
              if (value == 'settings') context.push('/settings');
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings_outlined, size: 20),
                    SizedBox(width: 12),
                    Text('Settings'),
                  ],
                ),
              ),
            ],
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
              return Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: TelegramColors.accentOf(brightness),
                ),
              );
            }
            if (state.chats.isEmpty) {
              return TelegramEmptyState(
                title: 'No chats yet',
                subtitle:
                    'Tap the + button to import your first Telegram export.',
                icon: Icons.forum_rounded,
                action: FilledButton.icon(
                  onPressed: _openImportSheet,
                  style: FilledButton.styleFrom(
                    backgroundColor: TelegramColors.accentOf(brightness),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded, size: 20),
                  label: const Text('Import a chat',
                      style: TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 15)),
                ),
              );
            }
            return ListView.separated(
              physics: const ClampingScrollPhysics(),
              itemCount: state.chats.length,
              separatorBuilder: (_, _) => Padding(
                padding: const EdgeInsets.only(left: 80),
                child: Container(
                  height: 0.5,
                  color: TelegramColors.dividerOf(brightness),
                ),
              ),
              itemBuilder: (context, i) {
                final chat = state.chats[i];
                return Dismissible(
                  key: ValueKey(chat.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red.shade400,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    child: const Icon(Icons.delete_outline_rounded,
                        color: Colors.white, size: 28),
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
      floatingActionButton: BlocBuilder<ChatListBloc, ChatListState>(
        builder: (context, state) {
          if (state.chats.isEmpty) return const SizedBox.shrink();
          return FloatingActionButton(
            onPressed: _openImportSheet,
            tooltip: 'Import chat',
            child: const Icon(Icons.add_rounded, size: 28),
          );
        },
      ),
    );
  }

  Future<bool> _confirmDelete(BuildContext context, String name) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text('Delete $name?',
            style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        content: const Text(
          'All imported messages and media references for this chat will be removed from the app.',
          style: TextStyle(fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('CANCEL'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('DELETE',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
    return ok ?? false;
  }
}
