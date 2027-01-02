import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/popular_tv_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'popular_tv_state.dart';

@injectable
class PopularTvCubit extends Cubit<PopularTvState> {
  PopularTvCubit(this._useCase) : super(PopularTvInitial());
  final PopularTvUseCase _useCase;
  Future<void> getPopularTv({int page = 1, String language = 'en-US'}) async {
    emit(PopularTvLoading());
    final res = await _useCase.invoke(page: page, language: language);
    switch (res) {
      case Success():
        emit(PopularTvSuccess(res.data));
      case Error():
        emit(PopularTvError(res.error));
    }
  }
}
