import 'dart:convert';
import 'dart:io';

import 'package:cinema_scope/core/Endpoints/api_endpoints.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/core/token.dart';
import 'package:cinema_scope/features/home/data/api/home_api_interface.dart';
import 'package:cinema_scope/features/home/data/models/movies_dto.dart';
import 'package:cinema_scope/features/home/data/models/tv_show_dto.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@Injectable(as: HomeApiInterface)
class HomeApiImp implements HomeApiInterface {
  @override
  Future<Result<MoviesDto>> getMoviesTrend() async {
    try {
      final url = Uri.parse(
        '${ApiEndpoints.tmdbBaseUrl}${ApiEndpoints.trendingMovies}?language=en-US',
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${Token.token}',
          'accept': 'application/json',
        },
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;

        final movies = MoviesDto.fromJson(json);

        return Success(movies);
      }

      return Error('Server Error: ${response.statusCode}');
    } on SocketException {
      return Error('No internet connection');
    } on FormatException {
      return Error('Invalid server response');
    } catch (e) {
      return Error('Error: $e');
    }
  }

  @override
  Future<Result<TvShowDto>> getTvShowsTrend() async {
    try {
      final url = Uri.parse(
        '${ApiEndpoints.tmdbBaseUrl}${ApiEndpoints.trendingTv}?language=en-US',
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${Token.token}',
          'accept': 'application/json',
        },
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;

        final movies = TvShowDto.fromJson(json);

        return Success(movies);
      }

      return Error('Server Error: ${response.statusCode}');
    } on SocketException {
      return Error('No internet connection');
    } on FormatException {
      return Error('Invalid server response');
    } catch (e) {
      return Error('Error: $e');
    }
  }

  @override
  Future<Result<MoviesDto>> getNowPlaying({int page=1}) async{
   try {
      final url = Uri.parse(
        '${ApiEndpoints.tmdbBaseUrl}${ApiEndpoints.nowPlayingMovies}?language=en-US?page=$page',
      );

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer ${Token.token}',
          'accept': 'application/json',
        },
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final json = jsonDecode(response.body) as Map<String, dynamic>;

        final movies = MoviesDto.fromJson(json);

        return Success(movies);
      }

      return Error('Server Error: ${response.statusCode}');
    } on SocketException {
      return Error('No internet connection');
    } on FormatException {
      return Error('Invalid server response');
    } catch (e) {
      return Error('Error: $e');
    }
  }
}
