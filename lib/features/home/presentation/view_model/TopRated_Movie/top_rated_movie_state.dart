part of 'top_rated_movie_cubit.dart';

@immutable
sealed class TopRatedMovieState {}

final class TopRatedMovieInitial extends TopRatedMovieState {}

final class TopRatedMovieLoading extends TopRatedMovieState {}

final class TopRatedMovieSuccess extends TopRatedMovieState {
  final MoviesEntity data;
  TopRatedMovieSuccess(this.data);
}

final class TopRatedMovieError extends TopRatedMovieState {
  TopRatedMovieError(this.error);
  final String error;
}
