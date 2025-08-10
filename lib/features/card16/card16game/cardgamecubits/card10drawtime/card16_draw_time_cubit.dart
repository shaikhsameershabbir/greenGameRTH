import 'package:diamond/features/card16/card16game/cardgamecubits/card10drawtime/card16_draw_time_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16DrawTimeCubit extends Cubit<Card16DrawTimeState> {
  final IO.Socket socket;

  Card16DrawTimeCubit({required this.socket}) : super(Card16DrawTimeInitial());

  void initializeDrawTimeSocket() {
    // print("================ pritinng draw time for card 16 ================");
    socket.emit("getDrawTime", 2);
    socket.off("getDrawTimeResponse");
    socket.on("getDrawTimeResponse", (drawtime) {
      // print("drawtime = $drawtime");
      emit(
        Card16DrawTimeLoaded(
          drawtime["drawTime"].toString(),
          drawtime["drawDate"].toString(),
        ),
      );
    });
  }
}
