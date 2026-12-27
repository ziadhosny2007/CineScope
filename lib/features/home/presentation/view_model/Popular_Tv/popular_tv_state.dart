part of 'popular_tv_cubit.dart';

@immutable
sealed class PopularTvState {}

final class PopularTvInitial extends PopularTvState {}

final class PopularTvLoading extends PopularTvState {}

final class PopularTvSuccess extends PopularTvState {
  final TvShowEntity data;
  PopularTvSuccess(this.data);
}

final class PopularTvError extends PopularTvState {
  PopularTvError(this.error);
  final String error;
}
