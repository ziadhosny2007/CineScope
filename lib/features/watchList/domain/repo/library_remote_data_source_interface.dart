import 'package:cinema_scope/features/watchList/data/model/media_item_model.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';

abstract interface class LibraryRemoteDataSource {
  Future<void> add(ListType type, MediaItemModel item);
  Future<void> remove(ListType type, String docId);
  Future<Set<ListType>> getStatus(String docId);
  Stream<List<MediaItemModel>> watchList(ListType type);
}