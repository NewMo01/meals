import 'package:dartz/dartz.dart';
import '../models/ingredient.dart';
import '../sources/ingredient_web_service.dart';
import '../../presentation/general.dart';

abstract class IngredientRepo {
  final IngredientService _ingredientService;

  IngredientRepo({required IngredientService service})
    : _ingredientService = service;

  Future<Either<AppErrors, List<Ingredient>>> getIngredients();
  Future<Either<AppErrors, List<String>>> getIngredientQuickList();
}

final class IngredientRepoImpl extends IngredientRepo {
  IngredientRepoImpl({required super.service});

  @override
  Future<Either<AppErrors, List<Ingredient>>> getIngredients() async {
    final List<Ingredient> ingredients = [];
    try {
      final res = await _ingredientService.fetchIngredients();
      for (Map<String, dynamic> json in res.data['meals']) {
        ingredients.add(Ingredient.fromJson(json));
      }
      return Right(ingredients);
    } catch (e) {
      return Left(AppErrors(e.toString()));
    }
  }
  
  @override
  Future<Either<AppErrors, List<String>>> getIngredientQuickList()async {
    final List<String> ingredients = [];
    try {
      final res = await _ingredientService.fetchIngredients();
      for (Map<String, dynamic> json in res.data['meals']) {
        ingredients.add(json['strIngredient']);
      }
      return Right(ingredients);
    } catch (e) {
      return Left(AppErrors(e.toString()));
    }
  }
}
