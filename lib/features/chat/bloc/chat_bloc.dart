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
