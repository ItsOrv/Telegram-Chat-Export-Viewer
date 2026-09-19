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

  const ChatState({
    this.status = ChatStatus.initial,
    this.chat,
    this.messages = const [],
    this.loadingOlder = false,
    this.reachedTop = false,
    this.error,
  });

  ChatState copyWith({
    ChatStatus? status,
    Chat? chat,
    List<Message>? messages,
    bool? loadingOlder,
    bool? reachedTop,
    String? error,
  }) =>
      ChatState(
        status: status ?? this.status,
        chat: chat ?? this.chat,
        messages: messages ?? this.messages,
        loadingOlder: loadingOlder ?? this.loadingOlder,
        reachedTop: reachedTop ?? this.reachedTop,
        error: error,
      );

  @override
  List<Object?> get props =>
      [status, chat, messages, loadingOlder, reachedTop, error];
}

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc(this._repo) : super(const ChatState()) {
    on<ChatOpened>(_onOpened);
    on<ChatLoadMoreOlder>(_onLoadMore);
  }

  final ChatRepository _repo;
  static const _pageSize = 80;
  int? _topRowId;

  Future<void> _onOpened(ChatOpened event, Emitter<ChatState> emit) async {
    emit(state.copyWith(status: ChatStatus.loading, messages: const []));
    try {
