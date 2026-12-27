import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';

abstract class HomeRepoInterface {
  Future<Result<MoviesEntity>> getMoviesTrend();
  Future<Result<TvShowEntity>> getTvShowTrend();
  Future<Result<MoviesEntity>> getNowPlayingMovies({int page = 1});
  Future<Result<TvShowEntity>> getAiringTodayTv({int page = 1});
  Future<Result<MoviesEntity>> getPopularMovie({int page = 1});
  Future<Result<TvShowEntity>> getPopularTv({int page = 1});
  Future<Result<MoviesEntity>> getTopRatedMovie({int page = 1});
  Future<Result<TvShowEntity>> getTopRatedTv({int page = 1});
  Future<Result<MoviesEntity>> getComingSoonMovie({int page = 1});
  Future<Result<TvShowEntity>> getComingSoonTv({int page = 1});
}
