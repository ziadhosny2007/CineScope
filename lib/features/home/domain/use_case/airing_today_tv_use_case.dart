import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/home/domain/entities/tv_show_entity.dart';
import 'package:cinema_scope/features/home/domain/repo/home_repo_interface.dart';
import 'package:injectable/injectable.dart';

@injectable
class AiringTodayTvUseCase {
  AiringTodayTvUseCase(this._repo);
  final HomeRepoInterface _repo;
  Future<Result<TvShowEntity>> invoke({
    int page = 1,
    String language = 'en-US',
  }) async => await _repo.getAiringTodayTv(page: page,language: language);
}
