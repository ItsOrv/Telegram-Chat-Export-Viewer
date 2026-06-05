import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/chat_repository.dart';
import '../../features/chat/bloc/chat_bloc.dart';
import '../../features/chat/screens/chat_info_screen.dart';
import '../../features/chat/screens/chat_screen.dart';
import '../../features/chat/screens/chat_stats_screen.dart';
import '../../features/chat_list/screens/chat_list_screen.dart';
import '../../features/media_viewer/screens/photo_viewer_screen.dart';
import '../../features/media_viewer/screens/video_player_screen.dart';
import '../../features/search/bloc/search_bloc.dart';
import '../../features/search/screens/search_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../settings/settings_controller.dart';

GoRouter buildRouter(ChatRepository repo, SettingsController settings) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const ChatListScreen(),
      ),
      GoRoute(
        path: '/chat/:id',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return BlocProvider(
            create: (_) => ChatBloc(repo)..add(ChatOpened(id)),
            child: const ChatScreen(),
          );
        },
      ),
      GoRoute(
        path: '/chat/:id/info',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ChatInfoScreen(chatId: id, repo: repo);
        },
      ),
      GoRoute(
        path: '/chat/:id/stats',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return ChatStatsScreen(chatId: id, repo: repo);
        },
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => BlocProvider(
          create: (_) => SearchBloc(repo),
          child: const SearchScreen(),
        ),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => SettingsScreen(controller: settings),
      ),
      GoRoute(
        path: '/photo',
        builder: (context, state) {
          final path = state.uri.queryParameters['path'] ?? '';
          final chatId =
              int.tryParse(state.uri.queryParameters['chat'] ?? '');
          return PhotoViewerScreen(
            path: path,
            chatId: chatId,
            repo: chatId == null ? null : repo,
          );
        },
      ),
      GoRoute(
        path: '/video',
        builder: (context, state) {
          final path = state.uri.queryParameters['path'] ?? '';
          return VideoPlayerScreen(path: path);
        },
      ),
    ],
  );
}
