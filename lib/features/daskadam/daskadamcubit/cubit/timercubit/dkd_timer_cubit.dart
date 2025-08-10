import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class DasKaDamTimerCubit extends Cubit<DasKaDamTimerState> {
  final IO.Socket socket;
  final DasKaDamDrawTimeCubit drawTime;
  // final ClearDataCubit clearDataCubit;

  DasKaDamTimerCubit({required this.socket, required this.drawTime})
    : super(DaskaDamTimerInitial());

  Future<void> initializeDasKaDamTimerSocket() async {
    print("i am inside Das ka dam TimerCubit.............................");

    // Example of handling a specific event
    socket.on('dkdTimer', (sec) {
      // print("10kadam timer $sec");
      if (int.parse(sec.toString()) == 1) {
        drawTime.initializeDrawTimeSocket();
      }
      emit(DasKaDamTimerUpdated(sec));
    });
    socket.connect();
  }
}
