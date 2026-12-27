import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/movie_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/person_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';

abstract class DetailsRepoInterface {
  Future<Result<MovieDetailsEntity>> getMovieDetails(int id);
  Future<Result<TvShowDetailsEntity>> getTvShowDetails(int id);
  Future<Result<TvSeasonDetailsEntity>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
  });
  Future<Result<PersonDetailsEntity>> getPersonDetails(int personId);
}
