import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/entity/user_entity.dart';

abstract class AuthDataSourceInterface {
  Future<Result<UserEntity>> signInWithEmail(String email, String password);

  Future<Result<UserEntity>> signInWithGoogle();
  Future<Result<UserEntity>> signUpWithEmail(
    String name,
    String email,
    String password,
  );
}
