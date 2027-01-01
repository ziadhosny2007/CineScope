import 'dart:async';

import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/use_case/usecases.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

sealed class WatchlistState {}

class WatchlistLoading extends WatchlistState {}

class WatchlistError extends WatchlistState {}

class WatchlistLoaded extends WatchlistState {
  WatchlistLoaded(this.lists, this.selected);

  final Map<ListType, List<MediaItem>> lists;
  final ListType selected;

  List<MediaItem> get items => lists[selected]!;
}

@injectable
class WatchlistCubit extends Cubit<WatchlistState> {
  WatchlistCubit(this._getWatchList, this._remove) : super(WatchlistLoading());

  final GetWatchList _getWatchList;
  final RemoveFromList _remove;

  final _subs = <StreamSubscription<List<MediaItem>>>[];
  final _lists = <ListType, List<MediaItem>>{};
  ListType _selected = ListType.toWatch;

  Future<void> load() async {
    await _cancel();
    _lists.clear();
    emit(WatchlistLoading());

    for (final type in ListType.values) {
      _subs.add(
        _getWatchList(type).listen((items) {
          _lists[type] = items;
          _emitLoaded();
        }, onError: (_) => emit(WatchlistError())),
      );
    }
  }

  void select(ListType type) {
    _selected = type;
    _emitLoaded();
  }

  Future<bool> remove(MediaItem item) async {
    try {
      await _remove(_selected, item.docId);
      return true;
    } catch (_) {
      return false;
    }
  }

  void _emitLoaded() {
    if (_lists.length == ListType.values.length) {
      emit(WatchlistLoaded(Map.of(_lists), _selected));
    }
  }

  Future<void> _cancel() async {
    await Future.wait(_subs.map((s) => s.cancel()));
    _subs.clear();
  }

  @override
  Future<void> close() async {
    await _cancel();
    return super.close();
  }
}
