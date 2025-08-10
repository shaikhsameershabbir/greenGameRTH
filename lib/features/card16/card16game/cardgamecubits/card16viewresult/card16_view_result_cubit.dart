import 'package:diamond/features/card16/card16game/cardgamecubits/card16viewresult/card16_view_result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16ViewResultCubit extends Cubit<Card16ViewResultState> {
  final IO.Socket socket;

  Card16ViewResultCubit({required this.socket})
    : super(Card16ViewResultStateInitial());

  Future<void> initializecard16GetResultsSocket(date, gameId) async {
    var sendData = {"drawDate": date, "gameId": gameId};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(Card16ViewResultStateLoaded(results: res, gameid: gameId));
    });
  }
}
