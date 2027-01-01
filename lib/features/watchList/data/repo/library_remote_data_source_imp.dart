import 'package:cinema_scope/features/watchList/data/model/media_item_model.dart';
import 'package:cinema_scope/features/watchList/domain/entities/media_item.dart';
import 'package:cinema_scope/features/watchList/domain/repo/library_remote_data_source_interface.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: LibraryRemoteDataSource)
class LibraryRemoteDataSourceImpl implements LibraryRemoteDataSource {
  LibraryRemoteDataSourceImpl(this._db, this._auth);

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  CollectionReference<Map<String, dynamic>> _list(ListType type) =>
      _db.collection('users').doc(_auth.currentUser!.uid).collection(type.path);

  @override
  Future<void> add(ListType type, MediaItemModel item) {
    final batch = _db.batch();
    batch.set(_list(type).doc(item.docId), {
      ...item.toMap(),
      'addedAt': FieldValue.serverTimestamp(),
    });
    if (type == ListType.watched) {
      batch.delete(_list(ListType.toWatch).doc(item.docId));
    }
    return batch.commit();
  }

  @override
  Future<void> remove(ListType type, String docId) =>
      _list(type).doc(docId).delete();

  @override
  Future<Set<ListType>> getStatus(String docId) async {
    final docs = await Future.wait(
      ListType.values.map((t) => _list(t).doc(docId).get()),
    );
    return {
      for (var i = 0; i < docs.length; i++)
        if (docs[i].exists) ListType.values[i],
    };
  }

  @override
  Stream<List<MediaItemModel>> watchList(ListType type) => _list(type)
      .orderBy('addedAt', descending: true)
      .snapshots()
      .map((s) => s.docs.map((d) => MediaItemModel.fromMap(d.data())).toList());
}
