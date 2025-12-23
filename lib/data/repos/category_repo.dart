import 'package:dartz/dartz.dart';
import '../sources/category_web_service.dart';
import '../../presentation/general.dart';

import '../models/category.dart';

abstract class CategoryRepo {
  CategoryRepo({required CategoryService service}) : _categoryService = service;
  final CategoryService _categoryService;

  Future<Either<AppErrors, List<Category>>> getCategories();
  Future<Either<AppErrors, List<String>>> getCategoriesQuickList();
}

final class CategoryRepoImpl extends CategoryRepo {
  CategoryRepoImpl({required super.service});

  @override
  Future<Either<AppErrors, List<Category>>> getCategories() async {
    try {
      final List<Category> cats = [];
      final res = await _categoryService.fetchCategories();
      for (Map<String, dynamic> json in res.data['categories']) {
        cats.add(Category.fromJson(json));
      }
      return right(cats);
    } catch (e) {
      return left(AppErrors(e.toString()));
    }
  }

  @override
  Future<Either<AppErrors, List<String>>> getCategoriesQuickList() async {
    try {
      final List<String> cats = [];
      final res = await _categoryService.fetchQuickList();
      for (Map<String, dynamic> json in res.data['meals']) {
        cats.add(json['strCategory'] as String);
      }
      return right(cats);
    } catch (e) {
      return left(AppErrors(e.toString()));
    }
  }
}
