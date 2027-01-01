import 'package:cinema_scope/features/watchList/data/model/media_item_model.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/repo/library_remote_data_source_interface.dart';
import 'package:cinema_scope/features/watchList/domain/repo/library_repository_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LibraryRepository)
class LibraryRepositoryImpl implements LibraryRepository {
  LibraryRepositoryImpl(this._remote);
  final LibraryRemoteDataSource _remote;

  @override
  Future<void> add(ListType type, MediaItem item) =>
      _remote.add(type, MediaItemModel.fromEntity(item));

  @override
  Future<void> remove(ListType type, String docId) =>
      _remote.remove(type, docId);

  @override
  Future<Set<ListType>> getStatus(String docId) => _remote.getStatus(docId);

  @override
  Stream<List<MediaItem>> watchList(ListType type) => _remote.watchList(type);
}
