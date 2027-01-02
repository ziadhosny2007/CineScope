import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/coming_soon_movie_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'coming_soon_movie_state.dart';

@injectable
class ComingSoonMovieCubit extends Cubit<ComingSoonMovieState> {
  ComingSoonMovieCubit(this._useCase) : super(ComingSoonMovieInitial());
  final ComingSoonMovieUseCase _useCase;
  Future<void> getComingSoonMovie({
    int page = 1,
    String language = 'en-US',
  }) async {
    emit(ComingSoonMovieLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(ComingSoonMovieSuccess(res.data));
      case Error():
        emit(ComingSoonMovieError(res.error));
    }
  }
}
