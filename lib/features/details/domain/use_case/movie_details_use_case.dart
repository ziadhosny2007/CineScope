import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/movie_details_entity.dart';
import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class MovieDetailsUseCase {
  MovieDetailsUseCase(this._repo);
  final DetailsRepoInterface _repo;
  Future<Result<MovieDetailsEntity>> invoke(
    int id, {
    String language = 'en-US',
  }) async => await _repo.getMovieDetails(id, language: language);
}
