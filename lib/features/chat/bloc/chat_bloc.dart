import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/chat.dart';
import '../../../data/models/message.dart';
import '../../../data/repositories/chat_repository.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();
  @override
  List<Object?> get props => [];
}

class ChatOpened extends ChatEvent {
  const ChatOpened(this.chatId);
  final int chatId;
  @override
  List<Object?> get props => [chatId];
}

class ChatLoadMoreOlder extends ChatEvent {
  const ChatLoadMoreOlder();
}

enum ChatStatus { initial, loading, ready, error }

class ChatState extends Equatable {
  final ChatStatus status;
  final Chat? chat;
  final List<Message> messages;
  final bool loadingOlder;
  final bool reachedTop;
  final String? error;
  final int? meId;

  const ChatState({
    this.status = ChatStatus.initial,
    this.chat,
    this.messages = const [],
    this.loadingOlder = false,
    this.reachedTop = false,
    this.error,
    this.meId,
  });

  ChatState copyWith({
    ChatStatus? status,
    Chat? chat,
    List<Message>? messages,
    bool? loadingOlder,
    bool? reachedTop,
    String? error,
    int? meId,
  }) =>
      ChatState(
        status: status ?? this.status,
        chat: chat ?? this.chat,
        messages: messages ?? this.messages,
        loadingOlder: loadingOlder ?? this.loadingOlder,
        reachedTop: reachedTop ?? this.reachedTop,
        error: error,
        meId: meId ?? this.meId,
      );

  @override
  List<Object?> get props =>
      [status, chat, messages, loadingOlder, reachedTop, error, meId];
}

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc(this._repo) : super(const ChatState()) {
    on<ChatOpened>(_onOpened);
    on<ChatLoadMoreOlder>(_onLoadMore);
  }

  final ChatRepository _repo;
  static const _pageSize = 80;

  Future<void> _onOpened(ChatOpened event, Emitter<ChatState> emit) async {
    emit(state.copyWith(status: ChatStatus.loading, messages: const []));
    try {
      final chat = await _repo.chatById(event.chatId);
      if (chat == null) {
        emit(state.copyWith(status: ChatStatus.error, error: 'Chat not found'));
        return;
      }
      final messages = await _repo.loadPage(
        chatId: event.chatId,
        limit: _pageSize,
      );
      final meId = _detectMeId(chat, messages);
      emit(state.copyWith(
        status: ChatStatus.ready,
        chat: chat,
        messages: messages,
        meId: meId,
        reachedTop: messages.length < _pageSize,
      ));
    } catch (e) {
      emit(state.copyWith(status: ChatStatus.error, error: e.toString()));
    }
  }

  int? _detectMeId(Chat chat, List<Message> messages) {
    final fromIds = messages
        .where((m) => !m.isService)
        .map((m) => m.fromId)
        .whereType<int>()
        .toSet();
    if (fromIds.isEmpty) return null;

    if (chat.type == ChatType.savedMessages) {
      return fromIds.first;
    }

    final notChatId = fromIds.where((id) => id != chat.id).toList();
    if (notChatId.length == 1) return notChatId.first;
    if (notChatId.isNotEmpty && fromIds.length == 2) {
      return notChatId.first;
    }
    return null;
  }

  Future<void> _onLoadMore(
      ChatLoadMoreOlder event, Emitter<ChatState> emit) async {
    if (state.loadingOlder || state.reachedTop || state.chat == null) return;
    if (state.messages.isEmpty) return;
    emit(state.copyWith(loadingOlder: true));
    final older = await _repo.loadPage(
      chatId: state.chat!.id,
      limit: _pageSize,
      beforeMessageId: state.messages.first.id,
    );
    emit(state.copyWith(
      messages: [...older, ...state.messages],
      loadingOlder: false,
      reachedTop: older.length < _pageSize,
    ));
  }
}
