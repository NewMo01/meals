import 'package:bloc/bloc.dart';
import '../../data/repos/area_repo.dart';
import '../../data/repos/category_repo.dart';
import '../../data/repos/ingredient_repo.dart';
import 'package:meta/meta.dart';

part 'quick_list_state.dart';

class QuickListCubit extends Cubit<QuickListState> {
  QuickListCubit({
    required CategoryRepo categoryRepo,
    required AreaRepo areaRepo,
    required IngredientRepo ingredientRepo,
  }) : _areaRepo = areaRepo,
       _categoryRepo = categoryRepo,
       _ingredientRepo = ingredientRepo,
       super(QuickListLoadingState());

  final CategoryRepo _categoryRepo;
  final AreaRepo _areaRepo;
  final IngredientRepo _ingredientRepo;

  Future<void> getCategoryQuickList() async {
    final res = await _categoryRepo.getCategoriesQuickList();
    _emit(res);
  }

  Future<void> getAreaQuickList() async {
    final res = await _areaRepo.getAreas();
    _emit(res);
  }

  Future<void> getIngredientQuickList() async {
    final res = await _ingredientRepo.getIngredientQuickList();
    _emit(res);
  }

  void _emit(res) {
    if (!isClosed) {
      res.fold(
        (l) => emit(QuickListFailedState(msg: l.msg)),
        (r) => emit(QuickListLoadedState(list: r)),
      );
    }
  }
}
