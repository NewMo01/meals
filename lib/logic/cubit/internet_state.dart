part of 'internet_cubit.dart';

@immutable
sealed class InternetState {}

final class InternetCheckState extends InternetState {}

final class InternetConnectedState extends InternetState {}

final class InternetDisconnectedState extends InternetState {
  final String msg;

  InternetDisconnectedState({required this.msg});
}
