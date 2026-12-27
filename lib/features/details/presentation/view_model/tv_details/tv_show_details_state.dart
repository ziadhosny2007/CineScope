part of 'tv_show_details_cubit.dart';

sealed class TvShowDetailsState {}

class TvShowDetailsInitial extends TvShowDetailsState {}

class TvShowDetailsLoading extends TvShowDetailsState {}

class TvShowDetailsSuccess extends TvShowDetailsState {
  TvShowDetailsSuccess(this.data);

  final TvShowDetailsEntity data;
}

class TvShowDetailsError extends TvShowDetailsState {
  TvShowDetailsError(this.message);

  final String message;
}