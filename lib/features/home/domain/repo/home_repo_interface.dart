import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';

abstract class HomeRepoInterface {
  Future<Result<MoviesEntity>> getMoviesTrend({
    String language = 'en-US',
  });

  Future<Result<TvShowEntity>> getTvShowTrend({
    String language = 'en-US',
  });

  Future<Result<MoviesEntity>> getNowPlayingMovies({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<TvShowEntity>> getAiringTodayTv({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<MoviesEntity>> getPopularMovie({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<TvShowEntity>> getPopularTv({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<MoviesEntity>> getTopRatedMovie({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<TvShowEntity>> getTopRatedTv({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<MoviesEntity>> getComingSoonMovie({
    int page = 1,
    String language = 'en-US',
  });

  Future<Result<TvShowEntity>> getComingSoonTv({
    int page = 1,
    String language = 'en-US',
  });
}