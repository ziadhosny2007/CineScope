import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/tv_details_entity.dart';
import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetTvShowDetailsUseCase {
  GetTvShowDetailsUseCase(this._repo);

  final DetailsRepoInterface _repo;

  Future<Result<TvShowDetailsEntity>> call(
    int id, {
    String language = 'en-US',
  }) {
    return _repo.getTvShowDetails(id, language: language);
  }
}
