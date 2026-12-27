part of 'tv_season_details_cubit.dart';

sealed class TvSeasonDetailsState {}

class TvSeasonDetailsInitial extends TvSeasonDetailsState {}

class TvSeasonDetailsLoading extends TvSeasonDetailsState {}

class TvSeasonDetailsSuccess extends TvSeasonDetailsState {
  TvSeasonDetailsSuccess(this.data);

  final TvSeasonDetailsEntity data;
}

class TvSeasonDetailsError extends TvSeasonDetailsState {
  TvSeasonDetailsError(this.message);

  final String message;
}
