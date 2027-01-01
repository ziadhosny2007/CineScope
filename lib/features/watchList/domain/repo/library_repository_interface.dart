import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';

abstract interface class LibraryRepository {
  Future<void> add(ListType type, MediaItem item);
  Future<void> remove(ListType type, String docId);
  Future<Set<ListType>> getStatus(String docId);
  Stream<List<MediaItem>> watchList(ListType type);
}