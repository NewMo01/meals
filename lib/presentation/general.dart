import 'package:flutter/widgets.dart';
import 'package:logger/logger.dart';
import 'pages/home_page.dart';
import 'pages/ingredient_page.dart';
import 'pages/search_page.dart';

Size screenSize = Size(0.0, 0.0);

final Logger log = Logger();

final class AppApies {
  static const String base = 'https://www.themealdb.com/';
  static const String randomMeal = 'api/json/v1/1/random.php';
  static const String mealsByName = 'api/json/v1/1/search.php'; // param =s=
  static const String mealsByFirstLetter =
      'api/json/v1/1/search.php'; // param =f=
  static const String mealsByCategory = 'api/json/v1/1/filter.php'; // param =c=
  static const String mealsByArea = 'api/json/v1/1/filter.php'; // param =a=
  static const String mealsByIngredient =
      'api/json/v1/1/filter.php'; // param =i=
  static const String mealById = 'api/json/v1/1/lookup.php'; // param =i=
  static const String ingredientsList = 'api/json/v1/1/list.php?i=list';
  static const String areasList = 'api/json/v1/1/list.php?a=list';
  static const String catList = 'api/json/v1/1/list.php?c=list';
  static const String categoriesDetails = 'api/json/v1/1/categories.php';
}

final class AppRoutes {
  static const String home = '/';
  static const String category = '/category';
  static const String mealsShow = 'mealsGridShow';
  static const String mealDetails = 'mealDetails';
  static const String ingredientDetails = '/ingredient';
}

List<Widget> homeScreenPages = [
  const HomePage(),
  SearchPage(),
  const IngredientPage(),
];

final class AppErrors {
  final String msg;
  AppErrors(this.msg);
}

final class AppFontFamilies {
  static const String inriaSans = 'InriaSans';
  static const String karantina = 'Karantina';
  static const String philosopher = 'Philosopher';
}

final class AppColors {
  static const Color orange = Color(0xffF87700);
}

final class AppVectors {
  static const String homeBottomIcon = 'assets/vectors/home_icon.svg';
  static const String searchBottomIcon = 'assets/vectors/search.svg';
  static const String ingredientsBottomIcon =
      'assets/vectors/ingredients_icon.svg';
}

final class AppImages {
  static const String splashImg = 'assets/imgs/splash_img.jpg';
}
