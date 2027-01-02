import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/coming_soon_tv_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'coming_soon_tv_state.dart';

@injectable
class ComingSoonTvCubit extends Cubit<ComingSoonTvState> {
  ComingSoonTvCubit(this._useCase) : super(ComingSoonTvInitial());
  final ComingSoonTvUseCase _useCase;
  Future<void> getComingSoonTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    emit(ComingSoonTvLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(ComingSoonTvSuccess(res.data));
      case Error():
        emit(ComingSoonTvError(res.error));
    }
  }
}
