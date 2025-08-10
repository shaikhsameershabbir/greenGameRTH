import 'package:diamond/features/card12/card12game/cardgamecubits/card12drawtime/card12_draw_time_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12timer/card12timer_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12timerCubit extends Cubit<Card12timerState> {
  final IO.Socket socket;
  final Card12DrawTimeCubit drawTime;
  // final ClearDataCubit clearDataCubit;

  Card12timerCubit({required this.socket, required this.drawTime})
    : super(Card12timerStateInitial());

  Future<void> initializeCard12TimerSocket() async {
    print(
      "i am insideinitializeCard12TimerSocket.............................",
    );

    // Example of handling a specific event
    socket.on('12CardTimer', (sec) {
      // print("card12 timer $sec");
      if (int.parse(sec.toString()) == 1) {
        drawTime.initializeDrawTimeSocket();
      }
      emit(Card12timerStateUpdated(sec));
    });
    socket.connect();
  }
}
