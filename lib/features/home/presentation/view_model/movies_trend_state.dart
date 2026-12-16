part of 'movies_trend_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

final class MoviesTrendLoading extends HomeState {}

final class MoviesTrendSuccess extends HomeState {
  final MoviesEntity data;
  MoviesTrendSuccess(this.data);
}

final class MoviesTrendError extends HomeState {
  MoviesTrendError(this.error);
  final String error;
}

final class TvShowTrendLoading extends HomeState {}

final class TvShowTrendSuccess extends HomeState {
  final TvShowEntity data;
  TvShowTrendSuccess(this.data);
}

final class TvShowTrendError extends HomeState {
  TvShowTrendError(this.error);
  final String error;
}
