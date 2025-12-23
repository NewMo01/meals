import 'package:bloc/bloc.dart';
import '../../data/repos/area_repo.dart';
import 'package:meta/meta.dart';

part 'areas_state.dart';

class AreasCubit extends Cubit<AreasState> {
  AreasCubit({required AreaRepo repo})
    : _repo = repo,
      super(AreasLoadingState());

  final AreaRepo _repo;

  Future<void> getAreas() async {
    final res = await _repo.getAreas();
    res.fold(
      (l) {
        if (!isClosed) {
          emit(AreasFailedState(msg: l.msg));
        }
      },
      (r) {
        if (!isClosed) {
          emit(AreasLoadedState(areas: r));
        }
      },
    );
  }
}
