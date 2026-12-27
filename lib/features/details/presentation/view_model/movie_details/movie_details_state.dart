part of 'movie_details_cubit.dart';

@immutable
sealed class MovieDetailsState {}

final class MovieDetailsInitial extends MovieDetailsState {}

final class MovieDetailsLoading extends MovieDetailsState {}

final class MovieDetailsSuccess<T> extends MovieDetailsState {
  MovieDetailsSuccess(this.data);
  final T data;
}

final class MovieDetailsError extends MovieDetailsState {
  MovieDetailsError(this.error);
  final String error;
}
