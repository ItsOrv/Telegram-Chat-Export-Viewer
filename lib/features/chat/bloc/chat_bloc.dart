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
  final String? meName;
  final int? highlightMessageId;
  final int highlightTick;

  const ChatState({
    this.status = ChatStatus.initial,
    this.chat,
    this.messages = const [],
    this.loadingOlder = false,
    this.reachedTop = false,
    this.error,
    this.meId,
    this.meName,
    this.highlightMessageId,
    this.highlightTick = 0,
  });

  ChatState copyWith({
    ChatStatus? status,
    Chat? chat,
    List<Message>? messages,
    bool? loadingOlder,
    bool? reachedTop,
    String? error,
    int? meId,
    String? meName,
    int? highlightMessageId,
    int? highlightTick,
    bool clearHighlight = false,
  }) =>
      ChatState(
        status: status ?? this.status,
        chat: chat ?? this.chat,
        messages: messages ?? this.messages,
        loadingOlder: loadingOlder ?? this.loadingOlder,
        reachedTop: reachedTop ?? this.reachedTop,
        error: error,
        meId: meId ?? this.meId,
        meName: meName ?? this.meName,
        highlightMessageId: clearHighlight
            ? null
            : (highlightMessageId ?? this.highlightMessageId),
        highlightTick: highlightTick ?? this.highlightTick,
      );

  @override
  List<Object?> get props => [
        status,
        chat,
        messages,
        loadingOlder,
        reachedTop,
        error,
        meId,
        meName,
        highlightMessageId,
        highlightTick,
      ];
}

class ChatHighlightRequested extends ChatEvent {
  const ChatHighlightRequested(this.messageId);
  final int messageId;
  @override
  List<Object?> get props => [messageId];
}

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc(this._repo) : super(const ChatState()) {
    on<ChatOpened>(_onOpened);
    on<ChatLoadMoreOlder>(_onLoadMore);
    on<ChatHighlightRequested>((event, emit) async {
      final tick = state.highlightTick + 1;
      emit(state.copyWith(
        highlightMessageId: event.messageId,
        highlightTick: tick,
      ));
      await Future<void>.delayed(const Duration(milliseconds: 1500));
      if (state.highlightTick == tick) {
        emit(state.copyWith(clearHighlight: true));
      }
    });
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
      final meName = meId == null ? _detectMeName(chat, messages) : null;
      emit(state.copyWith(
        status: ChatStatus.ready,
        chat: chat,
        messages: messages,
        meId: meId,
        meName: meName,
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

  String? _detectMeName(Chat chat, List<Message> messages) {
    final names = messages
        .where((m) => !m.isService && m.fromName.isNotEmpty)
        .map((m) => m.fromName)
        .toSet();
    if (names.isEmpty) return null;
    if (chat.type == ChatType.savedMessages) return names.first;
    final others = names.where((n) => n != chat.name).toList();
    if (others.length == 1) return others.first;
    if (others.isNotEmpty && names.length == 2) return others.first;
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
