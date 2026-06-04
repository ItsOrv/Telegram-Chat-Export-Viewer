import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/chat.dart';
import '../../../data/repositories/chat_repository.dart';

abstract class ChatListEvent extends Equatable {
  const ChatListEvent();
  @override
  List<Object?> get props => [];
}

class ChatListLoadRequested extends ChatListEvent {
  const ChatListLoadRequested();
}

class ChatListDeleteRequested extends ChatListEvent {
  const ChatListDeleteRequested(this.chatId);
  final int chatId;
  @override
  List<Object?> get props => [chatId];
}

enum ChatListStatus { initial, loading, ready, error }

class ChatListState extends Equatable {
  final ChatListStatus status;
  final List<Chat> chats;
  final String? error;

  const ChatListState({
    this.status = ChatListStatus.initial,
    this.chats = const [],
    this.error,
  });

  ChatListState copyWith({
    ChatListStatus? status,
    List<Chat>? chats,
    String? error,
  }) =>
      ChatListState(
        status: status ?? this.status,
        chats: chats ?? this.chats,
        error: error,
      );

  @override
  List<Object?> get props => [status, chats, error];
}

class ChatListBloc extends Bloc<ChatListEvent, ChatListState> {
  ChatListBloc(this._repo) : super(const ChatListState()) {
    on<ChatListLoadRequested>(_onLoad);
    on<ChatListDeleteRequested>(_onDelete);
  }

  final ChatRepository _repo;

  Future<void> _onLoad(
      ChatListLoadRequested event, Emitter<ChatListState> emit) async {
    emit(state.copyWith(status: ChatListStatus.loading));
    try {
      final chats = await _repo.listChats();
      emit(state.copyWith(status: ChatListStatus.ready, chats: chats));
    } catch (e) {
      emit(state.copyWith(status: ChatListStatus.error, error: e.toString()));
    }
  }

  Future<void> _onDelete(
      ChatListDeleteRequested event, Emitter<ChatListState> emit) async {
    await _repo.deleteChat(event.chatId);
    final updated = state.chats.where((c) => c.id != event.chatId).toList();
    emit(state.copyWith(chats: updated));
  }
}
