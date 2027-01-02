import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';
import 'package:cinema_scope/features/details/domain/use_case/get_tv_season_details_use_case.dart';
import 'package:injectable/injectable.dart';

part 'tv_season_details_state.dart';

@injectable
class TvSeasonDetailsCubit extends Cubit<TvSeasonDetailsState> {
  TvSeasonDetailsCubit(this._useCase) : super(TvSeasonDetailsInitial());

  final GetTvSeasonDetailsUseCase _useCase;

  Future<void> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
    String language = 'en-US',
  }) async {
    emit(TvSeasonDetailsLoading());

    final result = await _useCase.call(
      id: id,
      seasonNumber: seasonNumber,
      language: language,
    );

    switch (result) {
      case Success():
        emit(TvSeasonDetailsSuccess(result.data));

      case Error():
        emit(TvSeasonDetailsError(result.error));
    }
  }
}
