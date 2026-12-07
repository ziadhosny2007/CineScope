import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/entity/user_entity.dart';
import 'package:cinema_scope/features/auth/domain/repo/auth_data_source_interface.dart';
import 'package:cinema_scope/features/auth/domain/repo/auth_repo_interface.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepoInterface)
class AuthRepoImp implements AuthRepoInterface {
  final AuthDataSourceInterface dataSource;
  AuthRepoImp(this.dataSource);

  @override
  Future<Result<UserEntity>> signInWithGoogle() async =>
      await dataSource.signInWithGoogle();

  @override
  Future<Result<UserEntity>> signInWithEmail(
    String email,
    String password,
  ) async => await dataSource.signInWithEmail(email, password);
  @override
  Future<Result<UserEntity>> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async => await dataSource.signUpWithEmail(name, email, password);
}
