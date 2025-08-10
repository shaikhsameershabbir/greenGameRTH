import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/golden_wheel_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GoldenChakriWinnerCubit extends Cubit<GoldenChakriWinnerState> {
  final IO.Socket socket;
  String? winner;
  String? xValue;

  GoldenChakriWinnerCubit({required this.socket})
    : super(GoldenChakriWinnerInitial());

  Future<void> initializeGoldenWinnerSocket() async {
    // {winner: 1, xValue: 1}
    socket.off("goldenWinner");
    socket.on('goldenWinner', (dkdResponse) {
      // WheelState.outerWheelState = "IDEL ${dkdResponse['winner'].toString()}";
      // WheelState.innerWheelState = dkdResponse['xValue'].toString();

      // print("goldenWinner winner hellllllooooo ===  $dkdResponse");

      winner = dkdResponse['winner'].toString();
      xValue = dkdResponse['xValue'].toString();

      if (winner == "0" || winner == "10") {
        GoldenWheelState.outerWheelState = "Timeline 00";
      } else {
        GoldenWheelState.outerWheelState = "Timeline $winner!$winner!";
      }

      emit(GoldenChakriWinnerUpdated(winner!, xValue!));
    });

    // socket.connect();
  }
}
