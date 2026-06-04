import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/telegram_colors.dart';
import '../../../core/utils/date_formatter.dart';
import '../bloc/search_bloc.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => context.pop()),
        title: TextField(
          controller: _controller,
          focusNode: _focus,
          onChanged: (v) => context.read<SearchBloc>().add(SearchQueryChanged(v)),
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Search messages',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _controller.clear();
              context.read<SearchBloc>().add(const SearchQueryChanged(''));
            },
          )
        ],
      ),
      body: BlocBuilder<SearchBloc, SearchState>(
        builder: (context, state) {
          if (state.query.isEmpty) {
            return const Center(
              child: Text(
                'Type to search across all your imported chats',
                style: TextStyle(color: TelegramColors.textSecondary),
              ),
            );
          }
          if (state.searching && state.hits.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state.hits.isEmpty) {
            return Center(
              child: Text('No matches for "${state.query}"'),
            );
          }
          return ListView.separated(
            itemCount: state.hits.length,
            separatorBuilder: (_, __) => const Divider(height: 0),
            itemBuilder: (context, i) {
              final h = state.hits[i];
              return ListTile(
                title: Text(h.fromName.isEmpty ? 'You' : h.fromName,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: _highlight(h.preview, state.query),
                trailing: Text(
                  DateFormatter.chatListTime(h.date),
                  style: const TextStyle(fontSize: 12, color: TelegramColors.textSecondary),
                ),
                onTap: () => context.go('/chat/${h.chatId}'),
              );
            },
          );
        },
      ),
    );
  }

  Widget _highlight(String text, String query) {
    if (query.isEmpty) return Text(text, maxLines: 2, overflow: TextOverflow.ellipsis);
    final lower = text.toLowerCase();
    final q = query.toLowerCase();
    final idx = lower.indexOf(q);
    if (idx < 0) return Text(text, maxLines: 2, overflow: TextOverflow.ellipsis);
    return RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: const TextStyle(color: TelegramColors.textPrimary, fontSize: 14),
        children: [
          TextSpan(text: text.substring(0, idx)),
          TextSpan(
            text: text.substring(idx, idx + query.length),
            style: const TextStyle(
              backgroundColor: Color(0xFFFFEB3B),
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: text.substring(idx + query.length)),
        ],
      ),
    );
  }
}
