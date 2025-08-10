import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/counternettopay/golden_counter_nettopay_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GoldenCountersaleNettotpayCubit
    extends Cubit<GoldenCountersaleNettotpayState> {
  final IO.Socket socket;

  GoldenCountersaleNettotpayCubit({required this.socket})
    : super(GoldenCountersaleNettotpayStateInitial());

  Future<void> initializeCounterSaleNettoPaySocket(
    fromdate,
    todate,
    gameId,
  ) async {
    try {
      var data = {
        "fromDate": fromdate.toString(),
        "toDate": todate.toString(),
        "gameId": 4,
      };

      socket.emit("getUserAccountForGame", data);

      socket.on('getAddcountDataAllResponse', (response) {
        emit(GoldenCountersaleNettotpayStateUpdated(response));
      });
    } catch (e) {
      print("error in CountersaleNettotpayCubit");
    }
  }

  Future<void> getAllAccountData(fromdate, todate) async {
    var data = {"fromDate": fromdate, "toDate": todate};

    socket.emit("getAllAccount", data);
    // socket.off("getAllAccount");
    socket.on("getAllAccountResponse", (accountResponse) {
      print(
        "8888888888888888888888888 priting account response data=================",
      );
      print("$accountResponse");
      emit(GoldenCountersaleNettotpayStateUpdated(accountResponse));
      print(
        "8888888888888888888888888 priting account response=================",
      );
    });
  }
}
