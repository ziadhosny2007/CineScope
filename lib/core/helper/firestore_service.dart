import 'package:cloud_firestore/cloud_firestore.dart';

/// Service عامة لأي collection في Firestore.
class FirestoreService<T> {
  FirestoreService({
    required String collectionPath,
    required T Function(String id, Map<String, dynamic> data) fromMap,
    required Map<String, dynamic> Function(T value) toMap,
    FirebaseFirestore? firestore,
  }) : _collection = (firestore ?? FirebaseFirestore.instance)
           .collection(collectionPath)
           .withConverter<T>(
             fromFirestore: (snapshot, _) =>
                 fromMap(snapshot.id, snapshot.data()!),
             toFirestore: (value, _) => toMap(value),
           );

  final CollectionReference<T> _collection;

  /// إضافة document بـ id تلقائي، وبيرجع الـ id.
  Future<String> add(T value) async {
    final doc = await _collection.add(value);
    return doc.id;
  }

  /// إنشاء أو استبدال document بـ id محدد.
  Future<void> set(String id, T value) => _collection.doc(id).set(value);

  /// بيرجع null لو الـ document مش موجود.
  Future<T?> getById(String id) async {
    final snapshot = await _collection.doc(id).get();
    return snapshot.data();
  }

  Future<List<T>> getAll({Query<T> Function(Query<T> query)? build}) async {
    final Query<T> query = build?.call(_collection) ?? _collection;
    final snapshot = await query.get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  /// تعديل fields معينة بس (لازم الـ document يكون موجود).
  Future<void> update(String id, Map<String, Object?> fields) =>
      _collection.doc(id).update(fields);

  Future<void> delete(String id) => _collection.doc(id).delete();

  /// تحديثات لحظية للـ collection.
  Stream<List<T>> watchAll({Query<T> Function(Query<T> query)? build}) {
    final Query<T> query = build?.call(_collection) ?? _collection;
    return query.snapshots().map(
      (snapshot) => snapshot.docs.map((doc) => doc.data()).toList(),
    );
  }

  Stream<T?> watchById(String id) =>
      _collection.doc(id).snapshots().map((snapshot) => snapshot.data());
}

// مثال للاستخدام:
//
// class AppUser {
//   AppUser({required this.id, required this.name, required this.age});
//
//   final String id;
//   final String name;
//   final int age;
//
//   factory AppUser.fromMap(String id, Map<String, dynamic> map) => AppUser(
//         id: id,
//         name: map['name'] as String,
//         age: (map['age'] as num).toInt(),
//       );
//
//   Map<String, dynamic> toMap() => {'name': name, 'age': age};
// }
//
// final users = FirestoreService<AppUser>(
//   collectionPath: 'users',
//   fromMap: AppUser.fromMap,
//   toMap: (user) => user.toMap(),
// );
//
// await users.add(AppUser(id: '', name: 'Ali', age: 25));
// final adults = await users.getAll(
//   build: (q) => q.where('age', isGreaterThanOrEqualTo: 18),
// );
