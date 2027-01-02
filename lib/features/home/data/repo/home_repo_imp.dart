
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
  Future<Result<MoviesEntity>> getMoviesTrend({
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getMoviesTrend(language: language);

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getTvShowTrend({
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getTvShowTrend(language: language);

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<MoviesEntity>> getNowPlayingMovies({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getNowPlaying(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getAiringTodayTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getAiringTodayTv(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<MoviesEntity>> getPopularMovie({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getPopularMovie(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getPopularTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getPopularTv(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<MoviesEntity>> getTopRatedMovie({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getTopRatedMovie(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getTopRatedTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getTopRatedTv(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<MoviesEntity>> getComingSoonMovie({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getComingSoonMovie(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowEntity>> getComingSoonTv({
    int page = 1,
    String language = 'en-US',
  }) async {
    final res = await _dataSource.getComingSoonTv(
      page: page,
      language: language,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }
}
