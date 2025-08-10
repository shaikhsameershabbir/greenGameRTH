import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:saibaba/cubit/cleardata/clear_data_cubit.dart';
// import 'package:saibaba/cubit/drawtimecubit/draw_time_cubit.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> {
  final IO.Socket socket;

  final DasKaDamTimerCubit dasKaDamTimer;
  // final ClearDataCubit clearDataCubit;

  TimerCubit({required this.socket, required this.dasKaDamTimer})
    : super(TimerInitial());

  Future<void> initializeTimerSocket() async {
    print("i am inside TimerCubit.............................");

    // Example of handling a specific event
    socket.on('2minTimer', (sec) {
      print("$sec");

      emit(TimerUpdated(sec));
    });
    // dasKaDamTimer.initializeDasKaDamTimerSocket();
    socket.connect();
  }
}
