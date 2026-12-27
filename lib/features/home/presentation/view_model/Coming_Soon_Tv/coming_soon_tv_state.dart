part of 'coming_soon_tv_cubit.dart';

@immutable
sealed class ComingSoonTvState {}

final class ComingSoonTvInitial extends ComingSoonTvState {}

final class ComingSoonTvLoading extends ComingSoonTvState {}

final class ComingSoonTvSuccess extends ComingSoonTvState {
  final TvShowEntity data;
  ComingSoonTvSuccess(this.data);
}

final class ComingSoonTvError extends ComingSoonTvState {
  ComingSoonTvError(this.error);
  final String error;
}
