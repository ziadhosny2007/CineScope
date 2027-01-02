import 'package:cinema_scope/features/details/domain/repo/details_repo_interface.dart';
import 'package:injectable/injectable.dart';

import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/person_details_entity.dart';

@injectable
class GetPersonDetailsUseCase {
  final DetailsRepoInterface _repository;

  GetPersonDetailsUseCase(this._repository);

  Future<Result<PersonDetailsEntity>> call(
    int personId, {
    String language = 'en-US',
  }) {
    return _repository.getPersonDetails(personId, language: language);
  }
}
