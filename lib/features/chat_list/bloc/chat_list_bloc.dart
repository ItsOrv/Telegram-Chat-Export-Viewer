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
