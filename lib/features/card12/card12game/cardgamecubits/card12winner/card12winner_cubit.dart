import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_state.dart';
import 'package:diamond/features/card12/wheelstate/card12wheelstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12winnerCubit extends Cubit<Card12winnerState> {
  final IO.Socket socket;

  Card12winnerCubit({required this.socket}) : super(Card12winnerStateInitial());

  Future<void> initializeCard12WinnerSocket() async {
    // {winner: 1, xValue: 1}
    socket.off("card12Winner");
    socket.on('card12Winner', (card12Winner) {
      WheelState.outerWheelState = card12Winner["winner"].toString();
      print("card12Winner winnner $card12Winner");
      String winner = card12Winner['winner'].toString();
      String xValue = card12Winner['xValue'].toString();
      emit(Card12winnerStateUpdated(winner, xValue));
    });
    // socket.connect();
  }
}
