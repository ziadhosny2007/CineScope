import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:cinema_scope/features/profile/domain/entities/user_profile.dart';
import 'package:cinema_scope/features/profile/domain/repositories/profile_repository.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._remote);
  final ProfileRemoteDataSource _remote;

  @override
  Stream<UserProfile?> watchProfile() => _remote.watchUser().map(
        (u) => u == null
            ? null
            : UserProfile(
                name: u.displayName ?? '',
                email: u.email ?? '',
                photoUrl: u.photoURL,
              ),
      );

  @override
  Future<void> updateName(String name) => _remote.updateName(name);

  @override
  Future<void> sendPasswordReset() => _remote.sendPasswordReset();

  @override
  Future<void> signOut() => _remote.signOut();

  @override
  Future<void> deleteAccount() => _remote.deleteAccount();
}
