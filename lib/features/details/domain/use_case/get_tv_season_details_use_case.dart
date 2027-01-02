import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_season_details_entity.dart';
import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTvSeasonDetailsUseCase {
  GetTvSeasonDetailsUseCase(this._repo);

  final DetailsRepoInterface _repo;

  Future<Result<TvSeasonDetailsEntity>> call({
    required int id,
    required int seasonNumber,
    String language = 'en-US',
  }) {
    return _repo.getTvSeasonDetails(
      id: id,
      seasonNumber: seasonNumber,
      language: language,
    );
  }
}
