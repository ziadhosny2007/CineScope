// domain/usecases/
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/repo/library_repository_interface.dart';
import 'package:injectable/injectable.dart';
@injectable
class AddToList {
  AddToList(this._repo);
  final LibraryRepository _repo;
  Future<void> call(ListType type, MediaItem item) => _repo.add(type, item);
}
@injectable

class RemoveFromList {
  RemoveFromList(this._repo);
  final LibraryRepository _repo;
  Future<void> call(ListType type, String docId) => _repo.remove(type, docId);
}
@injectable

class GetStatus {
  GetStatus(this._repo);
  final LibraryRepository _repo;
  Future<Set<ListType>> call(String docId) => _repo.getStatus(docId);
}
@injectable

class GetWatchList {
  GetWatchList(this._repo);
  final LibraryRepository _repo;

  Stream<List<MediaItem>> call(ListType type) => _repo.watchList(type);
}
