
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
  Future<Result<MoviesDto>> getMoviesTrend({
    String language = 'en-US',
  }) async =>
      await _api.getMoviesTrend(language: language);

  @override
  Future<Result<TvShowDto>> getTvShowTrend({
    String language = 'en-US',
  }) async =>
      await _api.getTvShowsTrend(language: language);

  @override
  Future<Result<MoviesDto>> getNowPlaying({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getNowPlaying(page: page, language: language);

  @override
  Future<Result<TvShowDto>> getAiringTodayTv({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getAiringTodayTv(page: page, language: language);

  @override
  Future<Result<MoviesDto>> getPopularMovie({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getPopularMovie(page: page, language: language);

  @override
  Future<Result<TvShowDto>> getPopularTv({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getPopularTv(page: page, language: language);

  @override
  Future<Result<MoviesDto>> getTopRatedMovie({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getTopRatedMovie(page: page, language: language);

  @override
  Future<Result<TvShowDto>> getTopRatedTv({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getTopRatedTv(page: page, language: language);

  @override
  Future<Result<MoviesDto>> getComingSoonMovie({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getComingSoonMovie(page: page, language: language);

  @override
  Future<Result<TvShowDto>> getComingSoonTv({
    int page = 1,
    String language = 'en-US',
  }) async =>
      await _api.getComingSoonTv(page: page, language: language);
}
