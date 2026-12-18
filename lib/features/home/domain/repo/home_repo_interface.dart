import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';

abstract class HomeRepoInterface {
  Future<Result<MoviesEntity>> getMoviesTrend();
  Future<Result<TvShowEntity>> getTvShowTrend();
    Future<Result<MoviesEntity>> getNowPlaying({int page = 1});

}
