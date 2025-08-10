import 'package:diamond/features/greenchakrifuntimer/cubit/drawtimecubit/green_draw_time_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:saibaba/cubit/drawtimecubit/draw_time_state.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenDrawTimeCubit extends Cubit<GreenDrawTimeState> {
  final IO.Socket socket;

  GreenDrawTimeCubit({required this.socket}) : super(GreenDrawTimeInitial());

  void initializeDrawTimeSocket() {
    socket.emit("getDrawTime", 2);

    socket.on("getDrawTimeResponse", (drawtime) {
      emit(
        GreenDrawTimeLoaded(
          drawtime["drawTime"].toString(),
          drawtime["drawDate"].toString(),
        ),
      );
    });
  }
}
