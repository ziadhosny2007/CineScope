part of 'movies_trend_cubit.dart';

@immutable
sealed class MoviesTrendState {}

final class MoviesTrendInitial extends MoviesTrendState {}

final class MoviesTrendLoading extends MoviesTrendState {}

final class MoviesTrendSuccess extends MoviesTrendState {
  final MoviesEntity data;
  MoviesTrendSuccess(this.data);
}

final class MoviesTrendError extends MoviesTrendState {
  MoviesTrendError(this.error);
  final String error;
}

