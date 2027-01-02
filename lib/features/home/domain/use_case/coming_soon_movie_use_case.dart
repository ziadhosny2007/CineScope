import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class ComingSoonMovieUseCase {
  ComingSoonMovieUseCase(this._repo);
  final HomeRepoInterface _repo;
  Future<Result<MoviesEntity>> invoke({int page = 1,    String language = 'en-US',
}) async =>
      await _repo.getComingSoonMovie(page: page,language: language);
}
