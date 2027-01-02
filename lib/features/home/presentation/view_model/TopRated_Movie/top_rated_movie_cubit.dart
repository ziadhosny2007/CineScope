import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/top_rated_movie_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'top_rated_movie_state.dart';

@injectable
class TopRatedMovieCubit extends Cubit<TopRatedMovieState> {
  TopRatedMovieCubit(this._useCase) : super(TopRatedMovieInitial());
  final TopRatedMovieUseCase _useCase;
  Future<void> getTopRatedMovie({
    int page = 1,
    String language = 'en-US',
  }) async {
    emit(TopRatedMovieLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(TopRatedMovieSuccess(res.data));
      case Error():
        emit(TopRatedMovieError(res.error));
    }
  }
}
