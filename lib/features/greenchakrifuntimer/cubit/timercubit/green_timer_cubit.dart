import 'package:diamond/features/greenchakrifuntimer/cubit/drawtimecubit/green_draw_time_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:saibaba/cubit/cleardata/clear_data_cubit.dart';
// import 'package:saibaba/cubit/drawtimecubit/draw_time_cubit.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;
part 'green_timer_state.dart';

class GreenTimerCubit extends Cubit<GreenTimerState> {
  final IO.Socket socket;
  final GreenDrawTimeCubit drawTime;

  GreenTimerCubit({required this.socket, required this.drawTime})
    : super(GreenTimerInitial());

  Future<void> initializegreenTimerSocket() async {
    print("i am inside TimerCubit.............................");

    // Example of handling a specific event
    socket.on('1minTimer', (sec) {
      // print("green $sec");

      emit(GreenTimerUpdated(sec));
    });
    // dasKaDamTimer.initializeDasKaDamTimerSocket();
    socket.connect();
  }
}
