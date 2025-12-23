part of 'random_meal_cubit.dart';

@immutable
sealed class RandomMealState {}

final class RandomMealLoadingState extends RandomMealState {}

final class RandomMealLoadedstate extends RandomMealState {
  final Meal meal;

  RandomMealLoadedstate({required this.meal});
}

final class RandomMealFailedState extends RandomMealState {
  final String msg;

  RandomMealFailedState({required this.msg});
}
