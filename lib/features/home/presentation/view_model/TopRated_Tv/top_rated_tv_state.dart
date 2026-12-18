part of 'top_rated_tv_cubit.dart';

@immutable
sealed class TopRatedTvState {}

final class TopRatedTvInitial extends TopRatedTvState {}

final class TopRatedTvLoading extends TopRatedTvState {}

final class TopRatedTvSuccess extends TopRatedTvState {
  final TvShowEntity data;
  TopRatedTvSuccess(this.data);
}

final class TopRatedTvError extends TopRatedTvState {
  TopRatedTvError(this.error);
  final String error;
}
