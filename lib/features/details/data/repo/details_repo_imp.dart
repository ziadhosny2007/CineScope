import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/movie_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/person_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';
import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart';
import 'package:cinema_scope/features/details/domain/repo/details_data_source_interface.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: DetailsRepoInterface)
class DetailsRepoImp implements DetailsRepoInterface {
  DetailsRepoImp(this._dataSource);

  final DetailsDataSourceInterface _dataSource;

  @override
  Future<Result<MovieDetailsEntity>> getMovieDetails(int id) async {
    final res = await _dataSource.getMovieDetails(id);

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvShowDetailsEntity>> getTvShowDetails(int id) async {
    final res = await _dataSource.getTvShowDetails(id);

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<TvSeasonDetailsEntity>> getTvSeasonDetails({
    required int id,
    required int seasonNumber,
  }) async {
    final res = await _dataSource.getTvSeasonDetails(
      id: id,
      seasonNumber: seasonNumber,
    );

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }

  @override
  Future<Result<PersonDetailsEntity>> getPersonDetails(int personId) async {
    final res = await _dataSource.getPersonDetails(personId);

    switch (res) {
      case Success():
        return Success(res.data.toEntity());

      case Error():
        return Error(res.error);
    }
  }
}
