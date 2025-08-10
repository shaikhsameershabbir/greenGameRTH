import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit_state.dart';
import 'package:diamond/features/card12/wheelstate/card12wheelstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12Last10dataCubit extends Cubit<Card12Last10dataCubitState> {
  final IO.Socket socket;

  Card12Last10dataCubit({required this.socket})
    : super(Card12Last10dataCubitStateInitial());

  void initializeCard12Last10dataSocket(data) {
  

    emit(CCard12Last10dataCubitStateDataLoaded(data: data));
  }
}
