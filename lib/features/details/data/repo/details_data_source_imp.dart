import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/data/api/details_api_interface.dart';
import 'package:cinema_scope/features/details/data/model_dto/movie_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/person_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_details_dto.dart';
import 'package:cinema_scope/features/details/data/model_dto/tv_season_details_dto.dart';
import 'package:cinema_scope/features/details/domain/repo/details_data_source_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: DetailsDataSourceInterface)
class DetailsDataSourceImp implements DetailsDataSourceInterface {
  DetailsDataSourceImp(this._api);

  final DetailsApiInterface _api;

  @override
  Future<Result<MovieDetailsDto>> getMovieDetails(
    int id, {
    String language = 'en-US',
  }) {
    return _api.getMovieDetails(id, language: language);
  }

  @override
  Future<Result<TvSeasonDetailsDto>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
    String language = 'en-US',
  }) {
    return _api.getTvSeasonDetails(
      id: id,
      seasonNumber: seasonNumber,
      language: language,
    );
  }

  @override
  Future<Result<TvShowDetailsDto>> getTvShowDetails(
    int id, {
    String language = 'en-US',
  }) {
    return _api.getTvShowDetails(id, language: language);
  }

  @override
  Future<Result<PersonDetailsDto>> getPersonDetails(
    int personId, {
    String language = 'en-US',
  }) {
    return _api.getPersonDetails(personId, language: language);
  }
}
