import 'package:diamond/features/greenchakrifuntimer/cubit/greengetandviewresultcubit1/green_get_and_view_result_state1.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenGetAndViewResultCubit1 extends Cubit<GreenGetAndViewResultState1> {
  final IO.Socket socket;

  GreenGetAndViewResultCubit1({required this.socket})
    : super(GreenResultLoadedInitial1());

  Future<void> initializeGreenResultsSocket1(date, gameId) async {
    // print("================ initializeDasKaDamResultsSocket");
    var sendData = {"drawDate": date, "gameId": gameId};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      // print(results);
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(GreenResultLoaded1(results: res, gameid: gameId));
    });
  }
}
