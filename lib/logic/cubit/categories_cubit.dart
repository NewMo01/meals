import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import '../../data/models/category.dart';
import '../../data/repos/category_repo.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit({required CategoryRepo repo})
    : _repo = repo,
      super(CategoriesLoadingState());
  final CategoryRepo _repo;

  Future<void> getCategories() async {
    final res = await _repo.getCategories();
    res.fold(
      (l) {
        if (!isClosed) {
          emit(CategoriesFailedState(msg: l.msg));
        }
      },
      (r) {
        if (!isClosed) {
          emit(CategoriesLoadedState(categories: r));
        }
      },
    );
  }
}
