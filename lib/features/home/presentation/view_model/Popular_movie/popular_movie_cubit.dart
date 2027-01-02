import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/popular_movie_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
part 'popular_movie_state.dart';

@injectable
class PopularMovieCubit extends Cubit<PopularMovieState> {
  PopularMovieCubit(this._useCase) : super(PopularMovieInitial());
  final PopularMovieUseCase _useCase;

  Future<void> getPopularMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    emit(PopularMovieLoading());
    final res = await _useCase.invoke(page: page, language: language);

    switch (res) {
      case Success():
        emit(PopularMovieSuccess(res.data));
      case Error():
        emit(PopularMovieError(res.error));
    }
  }
}
