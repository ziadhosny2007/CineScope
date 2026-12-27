part of 'popular_movie_cubit.dart';

@immutable
sealed class PopularMovieState {}

final class PopularMovieInitial extends PopularMovieState {}

final class PopularMovieLoading extends PopularMovieState {}

final class PopularMovieSuccess extends PopularMovieState {
  final MoviesEntity data;
  PopularMovieSuccess(this.data);
}

final class PopularMovieError extends PopularMovieState {
  PopularMovieError(this.error);
  final String error;
}
