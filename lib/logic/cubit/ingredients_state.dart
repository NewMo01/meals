part of 'ingredients_cubit.dart';

@immutable
sealed class IngredientsState {}

final class IngredientsLoadingState extends IngredientsState {}

final class IngredientsLoadedState extends IngredientsState {
  final List<Ingredient> ingredients;

  IngredientsLoadedState({required this.ingredients});
}

final class IngredientsFailedState extends IngredientsState {
  final String msg;

  IngredientsFailedState({required this.msg});
}
