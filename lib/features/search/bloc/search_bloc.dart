import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/chat_repository.dart';

class SearchHit extends Equatable {
  final int chatId;
  final int messageId;
  final String fromName;
  final String preview;
  final DateTime date;

  const SearchHit({
    required this.chatId,
    required this.messageId,
    required this.fromName,
    required this.preview,
    required this.date,
  });

  @override
  List<Object?> get props => [chatId, messageId, fromName, preview, date];
}

abstract class SearchEvent extends Equatable {
  const SearchEvent();
  @override
  List<Object?> get props => [];
}

class SearchQueryChanged extends SearchEvent {
  const SearchQueryChanged(this.query);
  final String query;
  @override
  List<Object?> get props => [query];
}

class SearchState extends Equatable {
  final String query;
  final List<SearchHit> hits;
  final bool searching;

  const SearchState({
