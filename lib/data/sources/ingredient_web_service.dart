import 'package:dio/dio.dart';
import '../../presentation/general.dart';

abstract class IngredientService {
  IngredientService({required Dio dio}) : _dio = dio;
  final Dio _dio;

  Future<Response> fetchIngredients();
}

final class IngredientServiceImpl extends IngredientService {
  IngredientServiceImpl({required super.dio});

  @override
  Future<Response> fetchIngredients() {
    return _dio.get(AppApies.ingredientsList,queryParameters: {'i':'list'});
  }
}
