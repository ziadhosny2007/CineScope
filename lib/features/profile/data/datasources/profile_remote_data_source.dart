import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ProfileRemoteDataSource {
  ProfileRemoteDataSource(this._auth, this._db);
  final FirebaseAuth _auth;
  final FirebaseFirestore _db;

  Stream<User?> watchUser() => _auth.userChanges();

  Future<void> updateName(String name) =>
      _auth.currentUser!.updateDisplayName(name);

  Future<void> sendPasswordReset() =>
      _auth.sendPasswordResetEmail(email: _auth.currentUser!.email!);

  Future<void> signOut() async {
    await GoogleSignIn.instance.signOut();
    await _auth.signOut();
  }

  Future<void> deleteAccount() async {
    final user = _auth.currentUser!;
    // Check before deleting data, or a failed delete would lose the lists
    final last = user.metadata.lastSignInTime;
    if (!user.isAnonymous &&
        (last == null || DateTime.now().difference(last).inMinutes >= 5)) {
      throw FirebaseAuthException(code: 'requires-recent-login');
    }

    final userDoc = _db.collection('users').doc(user.uid);
    for (final name in ['to_watch', 'watched', 'favorites']) {
      final docs = (await userDoc.collection(name).get()).docs;
      for (var i = 0; i < docs.length; i += 450) {
        final batch = _db.batch();
        for (final doc in docs.skip(i).take(450)) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }
    }
    await user.delete();
  }
}