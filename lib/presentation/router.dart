import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/category.dart';
import '../data/models/ingredient.dart';
import '../logic/cubit/internet_cubit.dart';
import '../logic/cubit/selection_cubit.dart';
import 'general.dart';
import 'screens/ingredient_details.dart';
import 'screens/meals_grid_screen.dart';
import 'screens/category_screen.dart';
import 'screens/home.dart';
import 'screens/meal_details.dart';

final class MyRouter {
  static Route<dynamic>? setRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => SelectionCubit()),
              BlocProvider(create: (context) => InternetCubit()),
            ],
            child: const HomeScreen(),
          ),
        );
      case AppRoutes.mealDetails:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => MealDetailsScreen(id: settings.arguments as String),
        );
      case AppRoutes.category:
        return MaterialPageRoute(
          builder: (_) =>
              CategoryScreen(category: settings.arguments as Category),
        );

      case AppRoutes.mealsShow:
        return MaterialPageRoute(
          builder: (_) {
            final arg = settings.arguments as Map<String, dynamic>;
            return MealsGridScreen(name: arg['name'], by: arg['by']);
          },
        );
      case AppRoutes.ingredientDetails:
        return MaterialPageRoute(
          builder: (_) =>
              IngredientDetails(ingredient: settings.arguments as Ingredient),
        );
      default:
        return null;
    }
  }
}
