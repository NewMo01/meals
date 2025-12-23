part of 'categories_cubit.dart';

@immutable
sealed class CategoriesState {}

final class CategoriesLoadingState extends CategoriesState {}

final class CategoriesLoadedState extends CategoriesState {
  final List<Category> categories;
  CategoriesLoadedState({required this.categories});
}

final class CategoriesFailedState extends CategoriesState {
  final String msg;
  CategoriesFailedState({required this.msg});
}
