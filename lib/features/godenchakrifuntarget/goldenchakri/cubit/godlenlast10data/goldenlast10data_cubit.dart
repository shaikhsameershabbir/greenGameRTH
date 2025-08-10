import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/golden_wheel_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/godlenlast10data/goldenlast10data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GoldenLast10dataCubit extends Cubit<Goldenlast10dataState> {
  final IO.Socket socket;

  GoldenLast10dataCubit({required this.socket})
    : super(Goldenlast10dataStateInitial());

  void initializelast10GoldenDataSocket(data) {
    // print("===========printing last 10 results============");
    // print(data);

    String winner = data["data"][0]["winner"].toString();
    if (winner == "0" || winner == "10") {
      GoldenWheelState.outerWheelState = "Timeline 00";
    } else {
      GoldenWheelState.outerWheelState = "Timeline $winner$winner";
    }
    emit(Goldenlast10dataStateDataLoaded(data: data));
  }
}
