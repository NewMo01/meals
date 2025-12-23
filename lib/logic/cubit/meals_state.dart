part of 'meals_cubit.dart';

@immutable
sealed class MealsState {}

final class MealsInitialState extends MealsState {}

final class MealsLoadingState extends MealsState {}

final class MealsLoadedState extends MealsState {
  final List<Meal> meals;

  MealsLoadedState({required this.meals});
}

final class MealsFailedState extends MealsState {
  final String msg;

  MealsFailedState({required this.msg});
}
