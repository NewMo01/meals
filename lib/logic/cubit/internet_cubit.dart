import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:meta/meta.dart';

part 'internet_state.dart';

class InternetCubit extends Cubit<InternetState> {

 StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  InternetCubit() : super(InternetCheckState()) {
    
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen((List<ConnectivityResult> resList){
      if(resList.contains(ConnectivityResult.mobile) || resList.contains(ConnectivityResult.wifi)){
        emit(InternetConnectedState());
      } else {
        emit(InternetDisconnectedState(msg: 'No Internet Connection!'));
      }
    });
  }

  @override
  Future<void> close() {
    _connectivitySubscription?.cancel();
    return super.close();
  }
}
