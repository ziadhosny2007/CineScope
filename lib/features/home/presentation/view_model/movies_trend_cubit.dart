import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/movies_trend_use_case.dart';
import 'package:cinema_scope/features/home/domain/use_case/tv_show_trend_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'movies_trend_state.dart';

@injectable
class MoviesTrendCubit extends Cubit<HomeState> {
  MoviesTrendCubit(this._useCase, this._tvShowTrendUseCase)
    : super(HomeInitial());
  final MoviesTrendUseCase _useCase;
  final TvShowTrendUseCase _tvShowTrendUseCase;
int _requestId = 0;

Future<void> getMoviesTrend() async {
  final id = ++_requestId;
  emit(MoviesTrendLoading());
  final res = await _useCase.invoke();
  if (id != _requestId || isClosed) return;

  switch (res) {
    case Success():
      emit(MoviesTrendSuccess(res.data));
    case Error():
      emit(MoviesTrendError(res.error));
  }
}

Future<void> getTvShowTrend() async {
  final id = ++_requestId;
  emit(TvShowTrendLoading());
  final res = await _tvShowTrendUseCase.invoke();
  if (id != _requestId || isClosed) return;

  switch (res) {
    case Success():
      emit(TvShowTrendSuccess(res.data));
    case Error():
      emit(TvShowTrendError(res.error));
  }
}
}
