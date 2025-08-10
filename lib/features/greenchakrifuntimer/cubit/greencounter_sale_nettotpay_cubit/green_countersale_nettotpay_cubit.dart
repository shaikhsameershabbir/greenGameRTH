import 'package:diamond/features/greenchakrifuntimer/cubit/greencounter_sale_nettotpay_cubit/green_countersale_nettotpay_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenCountersaleNettotpayCubit
    extends Cubit<GreenCountersaleNettotpayState> {
  final IO.Socket socket;

  GreenCountersaleNettotpayCubit({required this.socket})
    : super(GreenCountersaleNettotpayStateInitial());

  Future<void> initializeCounterSaleNettoPaySocket(
    fromdate,
    todate,
    gameId,
  ) async {
    try {
      var data = {
        "fromDate": fromdate.toString(),
        "toDate": todate.toString(),
        "gameId": 5,
      };

      socket.emit("getUserAccountForGame", data);

      socket.on('getAddcountDataAllResponse', (response) {
        emit(GreenCountersaleNettotpayStateUpdated(response));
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
      emit(GreenCountersaleNettotpayStateUpdated(accountResponse));
      print(
        "8888888888888888888888888 priting account response=================",
      );
    });
  }
}
