import 'package:diamond/features/card12/card12game/cardgamecubits/card12viewresult/card12_view_result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12ViewResultCubit extends Cubit<Card12ViewResultState> {
  final IO.Socket socket;

  Card12ViewResultCubit({required this.socket})
    : super(Card12ViewResultStateInitial());

  Future<void> initializecard12GetResultsSocket(date, gameId) async {
    var sendData = {"drawDate": date, "gameId": 3};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(Card12ViewResultStateLoaded(results: res, gameid: gameId));
    });
  }
}
