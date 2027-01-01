import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/domain/usecases/profile_usecases.dart';

enum AccountState { idle, loading, signedOut, needsLogin, resetSent, error }

@injectable
class AccountCubit extends Cubit<AccountState> {
  AccountCubit(this._signOut, this._delete, this._reset)
      : super(AccountState.idle);
  final SignOut _signOut;
  final DeleteAccount _delete;
  final SendPasswordReset _reset;

  Future<void> signOut() => _run(_signOut.call, AccountState.signedOut);
  Future<void> delete() => _run(_delete.call, AccountState.signedOut);
  Future<void> resetPassword() => _run(_reset.call, AccountState.resetSent);

  Future<void> _run(Future<void> Function() action, AccountState done) async {
    if (state == AccountState.loading) return;
    emit(AccountState.loading);
    try {
      await action();
      emit(done);
    } on FirebaseAuthException catch (e) {
      emit(e.code == 'requires-recent-login'
          ? AccountState.needsLogin
          : AccountState.error);
    } catch (_) {
      emit(AccountState.error);
    }
  }
}
