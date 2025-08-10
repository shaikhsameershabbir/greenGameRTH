import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:fun_game_asia/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_state.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GetAndViewResultCubit extends Cubit<GetAndViewResultState> {
  final IO.Socket socket;

  GetAndViewResultCubit({required this.socket}) : super(ResultLoadedInitial());

  Future<void> initializeGetResultsSocket(date, gameId) async {
    var sendData = {"drawDate": date, "gameId": gameId};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(ResultLoaded(results: res, gameid: gameId));
    });
  }
}
