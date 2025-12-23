import 'package:bloc/bloc.dart';
import '../../data/models/meal.dart';
import '../../data/repos/meal_repo.dart';
import 'package:meta/meta.dart';

part 'random_meal_state.dart';

class RandomMealCubit extends Cubit<RandomMealState> {
  RandomMealCubit({required MealRepo repo})
    : _repo = repo,
      super(RandomMealLoadingState());

  final MealRepo _repo;

  Future<void> getRandomMeal() async {
    final res = await _repo.getRandomMeal();
    res.fold(
      (l) {
        if (!isClosed) {
          emit(RandomMealFailedState(msg: l.msg));
        }
      },
      (r) {
        if (!isClosed) {
          emit(RandomMealLoadedstate(meal: r));
        }
      },
    );
  }
}
