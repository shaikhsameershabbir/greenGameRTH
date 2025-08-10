import 'package:diamond/features/card12/card12game/cardgamecubits/card12drawtime/card12_draw_time_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12DrawTimeCubit extends Cubit<Card12DrawTimeState> {
  final IO.Socket socket;

  Card12DrawTimeCubit({required this.socket}) : super(Card12DrawTimeInitial());

  void initializeDrawTimeSocket() {
    socket.emit("getDrawTime", 3);
    socket.off("getDrawTimeResponse");
    socket.on("getDrawTimeResponse", (drawtime) {
      // print("drawtime = $drawtime");
      emit(
        Card12DrawTimeLoaded(
          drawtime["drawTime"].toString(),
          drawtime["drawDate"].toString(),
        ),
      );
    });
  }
}
