
import 'package:bloc/bloc.dart';


class SelectionCubit extends Cubit<int> {
  SelectionCubit() : super(0);

  changeSelection(int index) => emit(index);
}
