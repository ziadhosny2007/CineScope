import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/data/models/movies_dto.dart';
import 'package:cinema_scope/features/home/data/models/tv_show_dto.dart';

abstract class HomeDataSourceInterface {
  Future<Result<MoviesDto>> getMoviesTrend();
  Future<Result<TvShowDto>> getTvShowTrend();
  Future<Result<MoviesDto>> getNowPlaying({int page = 1});
}
