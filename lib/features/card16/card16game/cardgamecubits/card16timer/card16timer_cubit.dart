import 'package:diamond/features/card16/card16game/cardgamecubits/card10drawtime/card16_draw_time_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card16timer/card16timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16timerCubit extends Cubit<Card16timerState> {
  final IO.Socket socket;
  final Card16DrawTimeCubit drawTime;
  // final ClearDataCubit clearDataCubit;

  Card16timerCubit({required this.socket, required this.drawTime})
    : super(Card16timerStateInitial());

  Future<void> initializeCard16TimerSocket() async {
    print(
      "i am insideinitializeCard16TimerSocket.............................",
    );

    // Example of handling a specific event
    socket.on('16CardTimer', (sec) {
      // print("card16 timer $sec");
      if (int.parse(sec.toString()) == 1) {
        drawTime.initializeDrawTimeSocket();
      }
      emit(Card16timerStateUpdated(sec));
    });
    socket.connect();
  }
}
