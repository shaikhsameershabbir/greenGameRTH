import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/get_and_view_result/golden_view_result_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GoldenGetAndViewResultCubit extends Cubit<GoldenGetAndViewResultState> {
  final IO.Socket socket;

  GoldenGetAndViewResultCubit({
    required this.socket,
  }) : super(GoldenResultLoadedInitial());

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
      emit(GoldenResultLoaded(results: res, gameid: gameId));
    });
  }

  Future<void> initializegoldenResultsSocket(date, gameId) async {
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
      emit(GoldenChakriResultLoaded(results: res, gameid: gameId));
      // emit(DasKaDamResultLoaded1(results: res, gameid: gameId));
    });
  }

  Future<void> initializegoldenResultsSocket1(date, gameId) async {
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
      emit(GoldenChakriResultLoaded1(results: res, gameid: gameId));
    });
  }
}
