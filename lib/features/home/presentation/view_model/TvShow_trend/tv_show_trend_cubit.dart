import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/tv_show_trend_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'tv_show_trend_state.dart';
@injectable
class TvShowTrendCubit extends Cubit<TvShowTrendState> {
  TvShowTrendCubit(this._tvShowTrendUseCase) : super(TvShowTrendInitial());
  final TvShowTrendUseCase _tvShowTrendUseCase;

  Future<void> getTvShowTrend() async {
    emit(TvShowTrendLoading());
    final res = await _tvShowTrendUseCase.invoke();

    switch (res) {
      case Success():
        emit(TvShowTrendSuccess(res.data));
      case Error():
        emit(TvShowTrendError(res.error));
    }
  }
}
