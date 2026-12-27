part of 'now_playing_move_cubit.dart';

@immutable
sealed class NowPlayingMovieState {}

final class NowPlayingMovieInitial extends NowPlayingMovieState {}

final class NowPlayingMovieLoading extends NowPlayingMovieState {}

final class NowPlayingMovieSuccess extends NowPlayingMovieState {
  final MoviesEntity data;
  NowPlayingMovieSuccess(this.data);
}

final class NowPlayingMovieError extends NowPlayingMovieState {
  NowPlayingMovieError(this.error);
  final String error;
}
