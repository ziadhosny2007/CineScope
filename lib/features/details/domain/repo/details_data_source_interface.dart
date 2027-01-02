import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/data/model_dto/movie_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/person_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_season_details_dto.dart';

abstract class DetailsDataSourceInterface {
  Future<Result<MovieDetailsDto>> getMovieDetails(
    int id, {
    String language = 'en-US',
  });

  Future<Result<TvShowDetailsDto>> getTvShowDetails(
    int id, {
    String language = 'en-US',
  });

  Future<Result<TvSeasonDetailsDto>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
    String language = 'en-US',
  });

  Future<Result<PersonDetailsDto>> getPersonDetails(
    int personId, {
    String language = 'en-US',
  });
}
