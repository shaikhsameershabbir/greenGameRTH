import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class DasKaDamDrawTimeCubit extends Cubit<DasKaDamDrawTimeState> {
  final IO.Socket socket;

  DasKaDamDrawTimeCubit({required this.socket}) : super(DrawTimeInitial());

  void initializeDrawTimeSocket() {
    socket.emit("getDrawTime", 1);
    socket.off("getDrawTimeResponse");
    socket.on("getDrawTimeResponse", (drawtime) {
      // print("drawtime = $drawtime");
      emit(
        DasKaDamDrawTimeLoaded(
          drawtime["drawTime"].toString(),
          drawtime["drawDate"].toString(),
        ),
      );
    });
  }
}
