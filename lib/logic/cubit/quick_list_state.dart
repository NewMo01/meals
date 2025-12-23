part of 'quick_list_cubit.dart';

@immutable
sealed class QuickListState {}

final class QuickListLoadingState extends QuickListState {}

final class QuickListLoadedState extends QuickListState {
  final List list;

  QuickListLoadedState({required this.list});
}

final class QuickListFailedState extends QuickListState {
  final String msg;

  QuickListFailedState({required this.msg});
}
