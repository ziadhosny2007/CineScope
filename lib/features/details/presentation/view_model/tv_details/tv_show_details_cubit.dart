import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart';
import 'package:cinema_scope/features/details/domain/use_case/get_tv_show_details_use_case.dart';
import 'package:injectable/injectable.dart';

part 'tv_show_details_state.dart';

@injectable
class TvShowDetailsCubit extends Cubit<TvShowDetailsState> {
  TvShowDetailsCubit(this._useCase) : super(TvShowDetailsInitial());

  final GetTvShowDetailsUseCase _useCase;

  Future<void> getTvShowDetails(int id, {String language = 'en-US'}) async {
    emit(TvShowDetailsLoading());

    final result = await _useCase.call(id, language: language);

    switch (result) {
      case Success():
        emit(TvShowDetailsSuccess(result.data));

      case Error():
        emit(TvShowDetailsError(result.error));
    }
  }
}
