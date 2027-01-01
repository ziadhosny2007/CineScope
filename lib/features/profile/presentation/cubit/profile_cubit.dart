import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:cinema_scope/features/profile/domain/entities/user_profile.dart';
import 'package:cinema_scope/features/profile/domain/usecases/profile_usecases.dart';

@injectable
class ProfileCubit extends Cubit<UserProfile?> {
  ProfileCubit(this._watch, this._updateName) : super(null);
  final WatchProfile _watch;
  final UpdateName _updateName;
  StreamSubscription<UserProfile?>? _sub;

  void load() => _sub = _watch().listen(emit);

  Future<bool> rename(String name) async {
    try {
      await _updateName(name);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
