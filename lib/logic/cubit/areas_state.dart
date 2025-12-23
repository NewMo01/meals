part of 'areas_cubit.dart';

@immutable
sealed class AreasState {}

final class AreasLoadingState extends AreasState {}

final class AreasLoadedState extends AreasState {
  final List<String> areas;
  AreasLoadedState({required this.areas});
}

final class AreasFailedState extends AreasState {
  final String msg;
  AreasFailedState({required this.msg});
}
