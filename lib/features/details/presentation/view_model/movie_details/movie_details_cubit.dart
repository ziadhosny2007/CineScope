import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/use_case/movie_details_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'movie_details_state.dart';

@injectable
class MovieDetailsCubit extends Cubit<MovieDetailsState> {
  MovieDetailsCubit(this._movieDetailsUseCase) : super(MovieDetailsInitial());
  final MovieDetailsUseCase _movieDetailsUseCase;
  Future<void> getMovieDetails(int id, {String language = 'en-US'}) async {
    emit(MovieDetailsLoading());
    final res = await _movieDetailsUseCase.invoke(id, language: language);
    switch (res) {
      case Success():
        emit(MovieDetailsSuccess(res.data));

      case Error():
        emit(MovieDetailsError(res.error));
    }
  }
}
