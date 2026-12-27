import 'package:cinema_scope/core/helper/fun.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/entity/user_entity.dart';
import 'package:cinema_scope/features/auth/domain/repo/auth_data_source_interface.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthDataSourceInterface)
class AuthDataSourceImp implements AuthDataSourceInterface {
  @override
  Future<Result<UserEntity>> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async {
    try {
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final user = cred.user;
      if (user == null) return Error('User not found');

      await user.updateDisplayName(name);
      try {
        await user.sendEmailVerification();
      } catch (_) {}
      await user.reload();

      final fresh = FirebaseAuth.instance.currentUser ?? user;
      return Success(
        UserEntity(
          uid: fresh.uid,
          name: fresh.displayName ?? name,
          email: fresh.email,
          photoUrl: fresh.photoURL,
          emailVerified: fresh.emailVerified,
        ),
      );
    } on FirebaseAuthException catch (e) {
      return Error(Fun.authMessage(e.code));
    } catch (e) {
      return Error('Something went wrong. Please try again.');
    }
  }

  @override
  Future<Result<UserEntity>> signInWithGoogle() async {
    try {
      final googleUser = await GoogleSignIn.instance.authenticate();
      final googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) return Error('User not found');

      return Success(
        UserEntity(
          uid: user.uid,
          name: user.displayName,
          email: user.email,
          photoUrl: user.photoURL,
          emailVerified: user.emailVerified,
        ),
      );
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        return Error('Sign in cancelled');
      }
      return Error(e.description ?? 'Google sign in failed');
    } on FirebaseAuthException catch (e) {
      return Error(e.message ?? 'Firebase auth failed');
    } catch (e) {
      return Error(e.toString());
    }
  }

  @override
  Future<Result<UserEntity>> signInWithEmail(
    String email,
    String password,
  ) async {
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      await cred.user?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return Error('User not found');

      return Success(
        UserEntity(
          uid: user.uid,
          name: user.displayName,
          email: user.email,
          photoUrl: user.photoURL,
          emailVerified: user.emailVerified,
        ),
      );
    } on FirebaseAuthException catch (e) {
      return Error(Fun.authMessage(e.code)); // انقل الدالة دي هنا
    } catch (e) {
      return Error('Something went wrong. Please try again.');
    }
  }
}
