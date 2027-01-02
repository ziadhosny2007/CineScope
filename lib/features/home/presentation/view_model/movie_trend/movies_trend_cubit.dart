import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/movies_trend_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'movies_trend_state.dart';

@injectable
class MoviesTrendCubit extends Cubit<MoviesTrendState> {
  MoviesTrendCubit(this._useCase) : super(MoviesTrendInitial());
  final MoviesTrendUseCase _useCase;

  Future<void> getMoviesTrend({String language = 'en-US'}) async {
    emit(MoviesTrendLoading());
    final res = await _useCase.invoke(language: language);

    switch (res) {
      case Success():
        emit(MoviesTrendSuccess(res.data));
      case Error():
        emit(MoviesTrendError(res.error));
    }
  }
}
