import 'package:dio/dio.dart';
import '../../presentation/general.dart';

enum BY { id, cat, area, ingredient, letter }

abstract class MealService {
  MealService({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Response> fetchRandomMeal();
  Future<Response> fetchMealsBy(BY item, String value);
}

final class MealServiceImpl extends MealService {
  MealServiceImpl({required super.dio});

  @override
  Future<Response> fetchMealsBy(BY item, String value) {
    switch (item) {
      case BY.id:
        return _dio.get(AppApies.mealById, queryParameters: {'i': value});
      case BY.cat:
        return _dio.get(
          AppApies.mealsByCategory,
          queryParameters: {'c': value},
        );
      case BY.area:
        return _dio.get(AppApies.mealsByArea, queryParameters: {'a': value});
      case BY.ingredient:
        return _dio.get(
          AppApies.mealsByIngredient,
          queryParameters: {'i': value},
        );
      case BY.letter:
        if (value.isNotEmpty) {
          return _dio.get(
            AppApies.mealsByFirstLetter,
            queryParameters: {'f': value},
          );
        } else {
          throw AppErrors('Empty input');
        }
    }
  }

  @override
  Future<Response> fetchRandomMeal() {
    return _dio.get(AppApies.randomMeal);
  }
}
