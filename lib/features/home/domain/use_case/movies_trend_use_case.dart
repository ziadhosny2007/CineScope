import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/movies_entity.dart';
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class MoviesTrendUseCase {
  MoviesTrendUseCase(this._repo);
  final HomeRepoInterface _repo;
  Future<Result<MoviesEntity>> invoke() async => await _repo.getMoviesTrend();
}
