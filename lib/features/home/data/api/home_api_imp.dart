
import 'dart:convert';
import 'dart:io';

import 'package:cinema_scope/core/Endpoints/api_endpoints.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/core/api_key.dart';
import 'package:cinema_scope/features/home/data/api/home_api_interface.dart';
import 'package:cinema_scope/features/home/data/models/movies_dto.dart';
import 'package:cinema_scope/features/home/data/models/tv_show_dto.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@Injectable(as: HomeApiInterface)
class HomeApiImp implements HomeApiInterface {
  Future<Result<T>> _get<T>(
    String path,
    T Function(Map<String, dynamic> json) parse, {
    int? page,
    String language = 'en-US',
  }) async {
    try {
      final url = ApiEndpoints.tmdb(path, {
        'language': language,
        if (page != null) 'page': '$page',
      });

      final response = await http
          .get(
            url,
            headers: {
              'Authorization': 'Bearer ${ApiKey.apiKey}',
              'accept': 'application/json',
            },
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;
        return Success(parse(json));
      }

      return Error('Server Error: ${response.statusCode}');
    } on SocketException {
      return Error('No internet connection');
    } on HttpException {
      return Error('Could not reach the server');
    } on FormatException {
      return Error('Invalid server response');
    } catch (e) {
      return Error('Error: $e');
    }
  }

  @override
  Future<Result<MoviesDto>> getMoviesTrend({
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.trendingMovies,
        MoviesDto.fromJson,
        language: language,
      );

  @override
  Future<Result<TvShowDto>> getTvShowsTrend({
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.trendingTv,
        TvShowDto.fromJson,
        language: language,
      );

  @override
  Future<Result<MoviesDto>> getNowPlaying({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.nowPlayingMovies,
        MoviesDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<TvShowDto>> getAiringTodayTv({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.airingTodayTv,
        TvShowDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<MoviesDto>> getPopularMovie({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.popularMovies,
        MoviesDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<TvShowDto>> getPopularTv({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.popularTv,
        TvShowDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<MoviesDto>> getTopRatedMovie({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.topRatedMovies,
        MoviesDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<TvShowDto>> getTopRatedTv({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.topRatedTv,
        TvShowDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<MoviesDto>> getComingSoonMovie({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.upcomingMovies,
        MoviesDto.fromJson,
        page: page,
        language: language,
      );

  @override
  Future<Result<TvShowDto>> getComingSoonTv({
    int page = 1,
    String language = 'en-US',
  }) =>
      _get(
        ApiEndpoints.onTheAirTv,
        TvShowDto.fromJson,
        page: page,
        language: language,
      );
}
