import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import '../data/repos/area_repo.dart';
import '../data/repos/category_repo.dart';
import '../data/repos/ingredient_repo.dart';
import '../data/repos/meal_repo.dart';
import '../data/sources/area_web_service.dart';
import '../data/sources/category_web_service.dart';
import '../data/sources/ingredient_web_service.dart';
import '../data/sources/meal_web_service.dart';
import 'general.dart';

final getIt = GetIt.instance;

void setup() {
  getIt.registerSingleton<Dio>(Dio())
    ..options.baseUrl = AppApies.base
    ..options.connectTimeout = Duration(seconds: 10)
    ..options.receiveTimeout = Duration(seconds: 10);
  getIt.registerSingleton<MealService>(MealServiceImpl(dio: getIt<Dio>()));
  getIt.registerSingleton<MealRepo>(
    MealRepoImpl(service: getIt<MealService>()),
  );

  getIt.registerSingleton<CategoryService>(
    CategoryServiceImpl(dio: getIt<Dio>()),
  );
  getIt.registerSingleton<CategoryRepo>(
    CategoryRepoImpl(service: getIt<CategoryService>()),
  );

  getIt.registerSingleton<AreaService>(AreaServiceImpl(dio: getIt<Dio>()));
  getIt.registerSingleton<AreaRepo>(
    AreaRepoImpl(service: getIt<AreaService>()),
  );

  getIt.registerSingleton<IngredientService>(
    IngredientServiceImpl(dio: getIt<Dio>()),
  );
  getIt.registerSingleton<IngredientRepo>(
    IngredientRepoImpl(service: getIt<IngredientService>()),
  );
}
