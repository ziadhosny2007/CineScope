import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/use_case/now_playing_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'now_playing_move_state.dart';
@injectable
class NowPlayingMovieCubit extends Cubit<NowPlayingMovieState> {
  NowPlayingMovieCubit(this._useCase) : super(NowPlayingMovieInitial());
  final NowPlayingUseCase _useCase;

  Future<void> getNowPlayingMovies({int page=1}) async {
    emit(NowPlayingMovieLoading());

    final res = await _useCase.invoke(page: page);
      print('CUBIT page: $page');

    switch (res) {
      case Success():
        emit(NowPlayingMovieSuccess(res.data));
      case Error():
        emit(NowPlayingMovieError(res.error));
    }
  }
}
