import 'dart:async';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/use_case/usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class StatsCubit extends Cubit<Map<ListType, int>> {
  StatsCubit(this._getWatchList) : super(const {});
  final GetWatchList _getWatchList;
  final _subs = <StreamSubscription>[];

  void load() {
    for (final type in ListType.values) {
      _subs.add(
        _getWatchList(type).listen(
          (items) => emit({...state, type: items.length}),
          onError: (_) {},
        ),
      );
    }
  }

  @override
  Future<void> close() async {
    await Future.wait(_subs.map((s) => s.cancel()));
    return super.close();
  }
}
