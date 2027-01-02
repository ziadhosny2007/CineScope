import 'package:cinema_scope/features/profile/domain/entities/user_profile.dart';

abstract interface class ProfileRepository {
  Stream<UserProfile?> watchProfile();
  Future<void> updateName(String name);
  Future<void> sendPasswordReset();
  Future<void> signOut();
  Future<void> deleteAccount();
}
