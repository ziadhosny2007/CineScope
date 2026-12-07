import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/entity/user_entity.dart';
import 'package:cinema_scope/features/auth/domain/repo/auth_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class SignInWithEmailUseCase {
  final AuthRepoInterface repo;
  SignInWithEmailUseCase(this.repo);

  Future<Result<UserEntity>> call(String email, String password) =>
      repo.signInWithEmail(email, password);
}
