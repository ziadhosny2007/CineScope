part of 'tv_show_trend_cubit.dart';

@immutable
sealed class TvShowTrendState {}

final class TvShowTrendInitial extends TvShowTrendState {}

final class TvShowTrendLoading extends TvShowTrendState {}

final class TvShowTrendSuccess extends TvShowTrendState {
  final TvShowEntity data;
  TvShowTrendSuccess(this.data);
}

final class TvShowTrendError extends TvShowTrendState {
  TvShowTrendError(this.error);
  final String error;
}
