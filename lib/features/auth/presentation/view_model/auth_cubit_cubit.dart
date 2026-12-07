import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_up_use_case.dart';
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_with_email.dart';
import 'package:cinema_scope/features/auth/domain/use_case/auth_sign_with_google_use_case.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(
    this.signWithGoogleUseCase,
    this.signInWithEmailUseCase,
    this.signUpWithEmailUseCase,
  ) : super(AuthInitial());

  final AuthSignWithGoogleUseCase signWithGoogleUseCase;
  final SignInWithEmailUseCase signInWithEmailUseCase;

  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    final res = await signWithGoogleUseCase.call();
    switch (res) {
      case Success():
        emit(AuthSuccess(res.data));
      case Error():
        emit(AuthFailure(res.error));
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    emit(AuthLoading());
    final result = await signInWithEmailUseCase.call(email, password);
    switch (result) {
      case Success():
        emit(AuthSuccess(result.data));
      case Error():
        emit(AuthFailure(result.error));
    }
  }

  final SignUpWithEmailUseCase signUpWithEmailUseCase;

  Future<void> signUpWithEmail(
    String name,
    String email,
    String password,
  ) async {
    emit(AuthLoading());
    final result = await signUpWithEmailUseCase.call(name, email, password);
    switch (result) {
      case Success():
        emit(AuthSuccess(result.data));
      case Error():
        emit(AuthFailure(result.error));
    }
  }
}
