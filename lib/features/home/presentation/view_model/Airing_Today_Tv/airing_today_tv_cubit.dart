import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/airing_today_tv_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'airing_today_tv_state.dart';

@injectable
class AiringTodayTvCubit extends Cubit<AiringTodayTvState> {
  AiringTodayTvCubit(this._useCase) : super(AiringTodayTvInitial());
  final AiringTodayTvUseCase _useCase;
  Future<void> getAiringTodayTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    emit(AiringTodayTvLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(AiringTodayTvSuccess(res.data));
      case Error():
        emit(AiringTodayTvError(res.error));
    }
  }
}
