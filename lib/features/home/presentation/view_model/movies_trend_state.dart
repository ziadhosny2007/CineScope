part of 'movies_trend_cubit.dart';

@immutable
sealed class MoviesTrendState {}

final class MoviesTrendInitial extends MoviesTrendState {}

final class MoviesTrendLoading extends MoviesTrendState {}

final class MoviesTrendSuccess<T> extends MoviesTrendState {
  MoviesTrendSuccess(this.data);
  final T data;
}

final class MoviesTrendError extends MoviesTrendState {
  MoviesTrendError(this.error);
  final String error;
}
