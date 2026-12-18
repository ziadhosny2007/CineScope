import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/repo/home_data_souce_interface.dart';
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeRepoInterface)
class HomeRepoImp implements HomeRepoInterface {
  HomeRepoImp(this._dataSource);
  final HomeDataSourceInterface _dataSource;
  @override
  Future<Result<MoviesEntity>> getMoviesTrend() async {
    final res = await _dataSource.getMoviesTrend();
    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getTvShowTrend() async {
    final res = await _dataSource.getTvShowTrend();
    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<MoviesEntity>> getNowPlaying({int page = 1}) async {
    final res = await _dataSource.getNowPlaying(page: page);
    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }
}
