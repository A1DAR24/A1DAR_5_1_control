part of 'animal_cubit.dart';

@immutable
sealed class AnimalState {}

final class AnimalInitial extends AnimalState {}

final class SuccesState extends AnimalState {
  final String image;

  SuccesState(this.image);
}

final class LoadingState extends AnimalState {}

final class ErrorState extends AnimalState {
   final String error;

  ErrorState(this.error);
  
}
