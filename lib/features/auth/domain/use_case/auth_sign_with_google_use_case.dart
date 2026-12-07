import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/entity/user_entity.dart';
import 'package:cinema_scope/features/auth/domain/repo/auth_repo_interface.dart';

import 'package:injectable/injectable.dart';

@injectable
class AuthSignWithGoogleUseCase {
  final AuthRepoInterface repo;
  AuthSignWithGoogleUseCase(this.repo);

  Future<Result<UserEntity>> call() => repo.signInWithGoogle();
}