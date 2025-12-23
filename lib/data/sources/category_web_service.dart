import 'package:dio/dio.dart';
import '../../presentation/general.dart';

abstract class CategoryService {
  CategoryService({required Dio dio}) : _dio = dio;

  final Dio _dio;

  Future<Response> fetchCategories();
  Future<Response> fetchQuickList();
}

final class CategoryServiceImpl extends CategoryService {
  CategoryServiceImpl({required super.dio});

  @override
  Future<Response> fetchCategories() {
    return _dio.get(AppApies.categoriesDetails);
  }
  
  @override
  Future<Response> fetchQuickList() {
    return _dio.get(AppApies.catList);
  }
}
