import 'package:bloc/bloc.dart';
import 'package:cinema_scope/core/network/result.dart';
import 'package:cinema_scope/features/details/domain/entities/person_details_entity.dart';
import 'package:cinema_scope/features/details/domain/use_case/get_person_details_use_case.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

part 'person_details_state.dart';

@injectable
class PersonDetailsCubit extends Cubit<PersonDetailsState> {
  final GetPersonDetailsUseCase _getPersonDetailsUseCase;

  PersonDetailsCubit(this._getPersonDetailsUseCase)
    : super(PersonDetailsInitial());

  Future<void> getPersonDetails(
    int personId, {
    String language = 'en-US',
  }) async {
    emit(PersonDetailsLoading());

    final result = await _getPersonDetailsUseCase.call(
      personId,
      language: language,
    );

    if (isClosed) return;

    switch (result) {
      case Success<PersonDetailsEntity>():
        emit(PersonDetailsSuccess(result.data));

      case Error<PersonDetailsEntity>():
        emit(PersonDetailsError(result.error));
    }
  }
}
