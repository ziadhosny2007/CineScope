part of 'person_details_cubit.dart';



@immutable
sealed class PersonDetailsState {}

final class PersonDetailsInitial extends PersonDetailsState {}

final class PersonDetailsLoading extends PersonDetailsState {}

final class PersonDetailsSuccess extends PersonDetailsState {
  final PersonDetailsEntity person;

  PersonDetailsSuccess(this.person);
}

final class PersonDetailsError extends PersonDetailsState {
  final String message;

  PersonDetailsError(this.message);
}