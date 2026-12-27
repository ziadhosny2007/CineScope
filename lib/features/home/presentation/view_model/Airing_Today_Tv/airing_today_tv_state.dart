part of 'airing_today_tv_cubit.dart';

@immutable
sealed class AiringTodayTvState {}

final class AiringTodayTvInitial extends AiringTodayTvState {}

final class AiringTodayTvLoading extends AiringTodayTvState {}

final class AiringTodayTvSuccess extends AiringTodayTvState {
  final TvShowEntity data;
  AiringTodayTvSuccess(this.data);
}

final class AiringTodayTvError extends AiringTodayTvState {
  AiringTodayTvError(this.error);
  final String error;
}
