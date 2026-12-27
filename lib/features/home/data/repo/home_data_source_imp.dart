import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/data/api/home_api_interface.dart';
import 'package:cinema_scope/features/home/data/models/movies_dto.dart';
import 'package:cinema_scope/features/home/data/models/tv_show_dto.dart';
import 'package:cinema_scope/features/home/domain/repo/home_data_souce_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: HomeDataSourceInterface)
class HomeDataSourceImp implements HomeDataSourceInterface {
  HomeDataSourceImp(this._api);
  final HomeApiInterface _api;

  @override
  Future<Result<MoviesDto>> getMoviesTrend() async =>
      await _api.getMoviesTrend();

  @override
  Future<Result<TvShowDto>> getTvShowTrend() async =>
      await _api.getTvShowsTrend();

  @override
  Future<Result<MoviesDto>> getNowPlaying({int page = 1}) async =>
      await _api.getNowPlaying(page: page);

  @override
  Future<Result<TvShowDto>> getAiringTodayTv({int page = 1}) async =>
      await _api.getAiringTodayTv(page: page);

  @override
  Future<Result<MoviesDto>> getPopularMovie({int page = 1}) async =>
      await _api.getPopularMovie(page: page);

  @override
  Future<Result<TvShowDto>> getPopularTv({int page = 1}) async =>
      await _api.getPopularTv(page: page);

  @override
  Future<Result<MoviesDto>> getTopRatedMovie({int page = 1}) async =>
      await _api.getTopRatedMovie(page: page);

  @override
  Future<Result<TvShowDto>> getTopRatedTv({int page = 1}) async =>
      await _api.getTopRatedTv(page: page);

  @override
  Future<Result<MoviesDto>> getComingSoonMovie({int page = 1}) async =>
      await _api.getComingSoonMovie(page: page);

  @override
  Future<Result<TvShowDto>> getComingSoonTv({int page = 1}) async =>
      await _api.getComingSoonTv(page: page);
}
