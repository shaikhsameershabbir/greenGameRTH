import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_state1.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GetAndViewResultCubit1 extends Cubit<GetAndViewResultState1> {
  final IO.Socket socket;

  GetAndViewResultCubit1({required this.socket})
    : super(ResultLoadedInitial1());

  Future<void> initializeDasKaDamResultsSocket1(date, gameId) async {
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
      emit(DasKaDamResultLoaded1(results: res, gameid: gameId));
    });
  }
}
