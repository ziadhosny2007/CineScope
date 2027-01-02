import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cinema_scope/core/Endpoints/api_endpoints.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/core/api_key.dart';
import 'package:cinema_scope/features/details/data/api/details_api_interface.dart';
import 'package:cinema_scope/features/details/data/model_dto/movie_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/person_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_season_details_dto.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';

@Injectable(as: DetailsApiInterface)
class DetailsApiImp implements DetailsApiInterface {
  Future<Result<T>> _get<T>(
    String path,
    T Function(Map<String, dynamic> json) parse, {
    String? appendToResponse,
    String language = 'en-US',
  }) async {
    try {
      final queryParameters = <String, String>{'language': language};

      if (appendToResponse != null) {
        queryParameters['append_to_response'] = appendToResponse;
      }

      final url = ApiEndpoints.tmdb(path, queryParameters);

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

        print('========== DETAILS API ==========');
        print('Path: $path');
        print('Language: $language');
        print('Append: $appendToResponse');
        print('Response keys: ${json.keys.toList()}');

        if (path.contains('/person/')) {
          print('Combined Credits: ${json['combined_credits']}');
        } else {
          print('Videos data: ${json['videos']}');
        }

        print('=================================');

        return Success(parse(json));
      }

      return Error('Server Error: ${response.statusCode}');
    } on SocketException {
      return Error('No internet connection');
    } on HttpException {
      return Error('Could not reach the server');
    } on TimeoutException {
      return Error('Request timed out');
    } on FormatException {
      return Error('Invalid server response');
    } catch (e) {
      return Error('Error: $e');
    }
  }

  // Movie Details
  @override
  Future<Result<MovieDetailsDto>> getMovieDetails(
    int id, {
    String language = 'en-US',
  }) {
    return _get(
      ApiEndpoints.movieDetails(id),
      MovieDetailsDto.fromJson,
      appendToResponse: ApiEndpoints.movieDetailsAppend,
      language: language,
    );
  }

  // TV Show Details
  @override
  Future<Result<TvShowDetailsDto>> getTvShowDetails(
    int id, {
    String language = 'en-US',
  }) {
    return _get(
      ApiEndpoints.tvDetails(id),
      TvShowDetailsDto.fromJson,
      appendToResponse: ApiEndpoints.tvDetailsAppend,
      language: language,
    );
  }

  // TV Season Details
  @override
  Future<Result<TvSeasonDetailsDto>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
    String language = 'en-US',
  }) {
    return _get(
      ApiEndpoints.tvSeason(id, seasonNumber),
      TvSeasonDetailsDto.fromJson,
      language: language,
    );
  }

  // Person Details
  @override
  Future<Result<PersonDetailsDto>> getPersonDetails(
    int personId, {
    String language = 'en-US',
  }) {
    return _get(
      ApiEndpoints.personDetails(personId),
      PersonDetailsDto.fromJson,
      appendToResponse: ApiEndpoints.personDetailsAppend,
      language: language,
    );
  }
}
