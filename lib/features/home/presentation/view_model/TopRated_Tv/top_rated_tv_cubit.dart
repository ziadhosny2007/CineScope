import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/top_rated_tv_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'top_rated_tv_state.dart';

@injectable
class TopRatedTvCubit extends Cubit<TopRatedTvState> {
  TopRatedTvCubit(this._useCase) : super(TopRatedTvInitial());
  final TopRatedTvUseCase _useCase;
  Future<void> getTopRatedTv({int page = 1, String language = 'en-US'}) async {
    emit(TopRatedTvLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(TopRatedTvSuccess(res.data));
      case Error():
        emit(TopRatedTvError(res.error));
    }
  }
}
