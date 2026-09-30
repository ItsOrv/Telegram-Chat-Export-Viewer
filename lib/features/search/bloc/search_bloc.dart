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
    this.query = '',
    this.hits = const [],
    this.searching = false,
  });

  SearchState copyWith({String? query, List<SearchHit>? hits, bool? searching}) =>
      SearchState(
        query: query ?? this.query,
        hits: hits ?? this.hits,
        searching: searching ?? this.searching,
      );

  @override
  List<Object?> get props => [query, hits, searching];
}

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc(this._repo) : super(const SearchState()) {
    on<SearchQueryChanged>(_onQuery, transformer: _debounce());
  }

  final ChatRepository _repo;

  EventTransformer<E> _debounce<E>() {
    return (events, mapper) =>
        events.debounce(const Duration(milliseconds: 220)).switchMap(mapper);
  }

  Future<void> _onQuery(SearchQueryChanged e, Emitter<SearchState> emit) async {
    final q = e.query.trim();
    if (q.isEmpty) {
      emit(const SearchState());
      return;
    }
    emit(state.copyWith(query: q, searching: true));
    final rows = await _repo.searchByText(query: q);
    final hits = rows
        .map((r) => SearchHit(
              chatId: r.chatId,
              messageId: r.messageId,
              fromName: r.fromName,
              preview: r.plainText,
              date: r.date,
            ))
        .toList();
    emit(state.copyWith(hits: hits, searching: false));
  }
}

extension _Debounce<T> on Stream<T> {
  Stream<T> debounce(Duration duration) {
    Timer? timer;
    final controller = StreamController<T>();
    T? last;
    listen(
      (value) {
        last = value;
        timer?.cancel();
        timer = Timer(duration, () {
          if (last != null) controller.add(last as T);
        });
      },
      onDone: () {
        timer?.cancel();
        controller.close();
      },
    );
    return controller.stream;
  }

  Stream<R> switchMap<R>(Stream<R> Function(T) mapper) {
    final controller = StreamController<R>();
    StreamSubscription<R>? inner;
    listen(
      (value) {
        inner?.cancel();
        inner = mapper(value).listen(
          controller.add,
          onError: controller.addError,
        );
      },
      onDone: () async {
        await inner?.cancel();
        await controller.close();
      },
    );
    return controller.stream;
  }
}
