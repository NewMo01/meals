import 'package:bloc/bloc.dart';
import '../../data/models/ingredient.dart';
import '../../data/repos/ingredient_repo.dart';
import 'package:meta/meta.dart';

part 'ingredients_state.dart';

class IngredientsCubit extends Cubit<IngredientsState> {
  IngredientsCubit({required IngredientRepo repo})
    : _repo = repo,
      super(IngredientsLoadingState());

  final IngredientRepo _repo;

  Future<void> getIngredients() async {
    final res = await _repo.getIngredients();
    res.fold((l) => emit(IngredientsFailedState(msg: l.msg)), (r) {
      if (!isClosed) {
        emit(IngredientsLoadedState(ingredients: r));
      }
    });
  }
}
