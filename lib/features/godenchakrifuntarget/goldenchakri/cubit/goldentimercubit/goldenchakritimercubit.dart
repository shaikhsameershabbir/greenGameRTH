import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/check_bet_place.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/goldentimercubit/goldenchakritimerstate.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GoldenChakriTimerCubit extends Cubit<Goldenchakritimerstate> {
  final IO.Socket socket;
  final GoldenChakriWinnerCubit winnerCubit;

  GoldenChakriTimerCubit({required this.socket, required this.winnerCubit})
    : super(GoldenchakritimerstateInitial());

  Future<void> initializegodenTimerSocket() async {
    // print("i am inside TimerCubit.............................");

    // Example of handling a specific event
    socket.on('1minTimer', (sec) {
      // print("golden $sec");
      if (sec == 54) {
        CheckBetPlace.is_betPlace = false;
      }
      emit(GoldenchakritimerstateUpdated(sec));
    });
    // dasKaDamTimer.initializeDasKaDamTimerSocket();
    socket.connect();
  }
}
