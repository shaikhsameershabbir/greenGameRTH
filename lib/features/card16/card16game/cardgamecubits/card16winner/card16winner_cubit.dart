import 'package:diamond/features/card16/card16game/cardgamecubits/card16winner/card16winner_state.dart';
import 'package:diamond/features/card16/wheelstate/card16wheelstate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16winnerCubit extends Cubit<Card16winnerState> {
  final IO.Socket socket;

  Card16winnerCubit({required this.socket}) : super(Card16winnerStateInitial());

  Future<void> initializeCard16WinnerSocket() async {
    // print("@@@@@@@@@@2 card 16 winner socket initialized@@@@@@@@@@@@@");
    // {winner: 1, xValue: 1}
    socket.off("card16Winner");
    socket.on('card16Winner', (card16Winner) {
     
      String winner = card16Winner['winner'].toString();
      String xValue = card16Winner['xValue'].toString();
      emit(Card16winnerStateUpdated(winner, xValue));
    });
    // socket.connect();
  }
}
