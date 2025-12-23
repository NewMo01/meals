// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'package:meals/data/models/meal.dart';
import 'package:meals/data/repos/meal_repo.dart';
import 'package:meals/data/sources/meal_web_service.dart';

part 'meals_state.dart';

class MealsCubit extends Cubit<MealsState> {
  MealsCubit({required repo}) : _repo = repo, super(MealsInitialState());

  final MealRepo _repo;

  Future<void> getMealsBy(BY item, String value) async {
    emit(MealsLoadingState());
    final res = await _repo.getMealsBy(item, value);
    res.fold(
      (l) {
        if (!isClosed) {
          emit(MealsFailedState(msg: l.msg));
        }
      },
      (r) {
        if (!isClosed) {
          emit(MealsLoadedState(meals: r));
        }
      },
    );
  }
}
