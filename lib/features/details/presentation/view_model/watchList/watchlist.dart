// للـ Details
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/use_case/usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

class MediaStatusState {
  const MediaStatusState({
    this.lists = const {},
    this.isLoading = false,
    this.error,
  });

  final Set<ListType> lists;
  final bool isLoading;
  final String? error;
}

@injectable
class MediaStatusCubit extends Cubit<MediaStatusState> {
  MediaStatusCubit(this._getStatus, this._add, this._remove)
    : super(const MediaStatusState(isLoading: true));

  final GetStatus _getStatus;
  final AddToList _add;
  final RemoveFromList _remove;

  Future<void> load(String docId) => _run(() => _getStatus(docId));

  Future<void> toggle(ListType type, MediaItem item) async {
    if (state.isLoading) return; // يمنع الضغط المتكرر
    await _run(() async {
      if (state.lists.contains(type)) {
        await _remove(type, item.docId);
      } else {
        await _add(type, item);
      }
      return _getStatus(item.docId);
    });
  }

  Future<void> _run(Future<Set<ListType>> Function() action) async {
    emit(MediaStatusState(lists: state.lists, isLoading: true));
    try {
      final lists = await action();
      if (!isClosed) emit(MediaStatusState(lists: lists));
    } catch (_) {
      if (!isClosed) {
        emit(MediaStatusState(lists: state.lists, error: 'حصلت مشكلة'));
      }
    }
  }
}
