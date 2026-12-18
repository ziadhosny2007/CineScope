part of 'coming_soon_movie_cubit.dart';

@immutable
sealed class ComingSoonMovieState {}

final class ComingSoonMovieInitial extends ComingSoonMovieState {}

final class ComingSoonMovieLoading extends ComingSoonMovieState {}

final class ComingSoonMovieSuccess extends ComingSoonMovieState {
  final MoviesEntity data;
  ComingSoonMovieSuccess(this.data);
}

final class ComingSoonMovieError extends ComingSoonMovieState {
  ComingSoonMovieError(this.error);
  final String error;
}
