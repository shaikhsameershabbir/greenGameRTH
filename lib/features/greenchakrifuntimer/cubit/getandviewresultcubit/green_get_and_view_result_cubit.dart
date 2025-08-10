import 'package:diamond/features/greenchakrifuntimer/cubit/drawtimecubit/green_draw_time_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/getandviewresultcubit/green_get_and_view_result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenGetAndViewResultCubit extends Cubit<GreenGetAndViewResultState> {
  final IO.Socket socket;
  final GreenDrawTimeCubit drawtimegreen;

  GreenGetAndViewResultCubit({
    required this.socket,
    required this.drawtimegreen,
  }) : super(GreenResultLoadedInitial());

  Future<void> initializeGetResultsSocket(date, gameId) async {
    // print("===============calling method 1");
    var sendData = {"drawDate": date, "gameId": gameId};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(GreenResultLoaded(results: res, gameid: gameId));
    });
  }

  Future<void> initializeDasKaDamResultsSocket(date, gameId) async {
    // print("================ initializeDasKaDamResultsSocket");
    // print("===============calling method 2");

    var sendData = {"drawDate": date, "gameId": gameId};
    socket.emit("gateDateResult", sendData);

    socket.on('gateDateResultResponse', (results) {
      // print(results);
      List<Map<String, dynamic>> checkLength = List<Map<String, dynamic>>.from(
        results,
      );

      int gameid = gameId;

      List<Map<String, dynamic>> res = List<Map<String, dynamic>>.from(results);
      emit(GreenChakriResultLoaded(results: res, gameid: gameId));
      // emit(DasKaDamResultLoaded1(results: res, gameid: gameId));
    });
  }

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
      // emit(DasKaDamResultLoaded(results: res, gameid: gameId));
      emit(GreenChakriResultLoaded1(results: res, gameid: gameId));
    });
  }
}
