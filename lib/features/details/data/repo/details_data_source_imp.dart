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
  Future<Result<MovieDetailsDto>> getMovieDetails(int id) {
    return _api.getMovieDetails(id);
  }

  @override
  Future<Result<TvSeasonDetailsDto>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
  }) {
    return _api.getTvSeasonDetails(id: id, seasonNumber: seasonNumber);
  }

  @override
  Future<Result<TvShowDetailsDto>> getTvShowDetails(int id) {
    return _api.getTvShowDetails(id);
  }

  @override
  Future<Result<PersonDetailsDto>> getPersonDetails(int personId) async =>
      await _api.getPersonDetails(personId);
}
