import 'package:dartz/dartz.dart';
import '../models/meal.dart';
import '../sources/meal_web_service.dart';
import '../../presentation/general.dart';

abstract class MealRepo {
  MealRepo({required MealService service}) : _MealService = service;
  final MealService _MealService;

  Future<Either<AppErrors, Meal>> getRandomMeal();
  Future<Either<AppErrors, List<Meal>>> getMealsBy(BY item, String value);
}

final class MealRepoImpl extends MealRepo {
  MealRepoImpl({required super.service});

  @override
  Future<Either<AppErrors, List<Meal>>> getMealsBy(
    BY item,
    String value,
  ) async {
    final List<Meal> meals = [];
    try {
      final res = await _MealService.fetchMealsBy(item, value);

      for (Map<String, dynamic> json in res.data['meals']) {
        meals.add(Meal.fomJson(json));
      }
      log.d(meals);
      return Right(meals);
    } catch (e) {
      return Left(AppErrors(e.toString()));
    }
  }

  @override
  Future<Either<AppErrors, Meal>> getRandomMeal() async {
    try {
      final res = await _MealService.fetchRandomMeal();
      final Map<String, dynamic> json = (res.data['meals'] as List).first;

      final meal = Meal.fomJson(json);
      return right(meal);
    } on Exception catch (e) {
      return left(AppErrors(e.toString()));
    }
  }
}
