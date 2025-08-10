import 'package:diamond/features/greenchakrifuntimer/constants/green_wheel_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenchakriWinner/green_winner_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenWinnerCubit extends Cubit<GreenWinnerState> {
  final IO.Socket socket;

  GreenWinnerCubit({required this.socket}) : super(GreenWinnerInitial());

  Future<void> initializegreenWinnerSocket() async {
    // print("================== gettting all winners======");
    // {winner: 1, xValue: 1}
    socket.off("greenWinner");
    socket.on('greenWinner', (dkdResponse) {
      GreenWheelState.outerWheelState =
          "IDEL ${dkdResponse['winner'].toString()}";
      GreenWheelState.innerWheelState = dkdResponse['xValue'].toString();

      // print("green winner ===  $dkdResponse");
      // print("green winnner $dkdResponse");
      String winner = dkdResponse['winner'].toString();
      String xValue = dkdResponse['xValue'].toString();

      emit(GreenWinnerUpdated(winner, xValue));
    });
  }
}
