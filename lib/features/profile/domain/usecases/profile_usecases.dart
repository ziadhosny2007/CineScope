import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/domain/entities/user_profile.dart';
import 'package:cinema_scope/features/profile/domain/repositories/profile_repository.dart';

@lazySingleton
class WatchProfile {
  WatchProfile(this._repo);
  final ProfileRepository _repo;
  Stream<UserProfile?> call() => _repo.watchProfile();
}

@lazySingleton
class UpdateName {
  UpdateName(this._repo);
  final ProfileRepository _repo;
  Future<void> call(String name) => _repo.updateName(name);
}

@lazySingleton
class SendPasswordReset {
  SendPasswordReset(this._repo);
  final ProfileRepository _repo;
  Future<void> call() => _repo.sendPasswordReset();
}

@lazySingleton
class SignOut {
  SignOut(this._repo);
  final ProfileRepository _repo;
  Future<void> call() => _repo.signOut();
}

@lazySingleton
class DeleteAccount {
  DeleteAccount(this._repo);
  final ProfileRepository _repo;
  Future<void> call() => _repo.deleteAccount();
}
