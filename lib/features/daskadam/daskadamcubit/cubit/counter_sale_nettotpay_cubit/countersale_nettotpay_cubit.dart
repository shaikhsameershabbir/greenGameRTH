import 'package:diamond/features/daskadam/daskadamcubit/cubit/counter_sale_nettotpay_cubit/countersale_nettotpay_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class CountersaleNettotpayCubit extends Cubit<CountersaleNettotpayState> {
  final IO.Socket socket;

  CountersaleNettotpayCubit({required this.socket})
    : super(CountersaleNettotpayStateInitial());

  Future<void> initializeCounterSaleNettoPaySocket(
    fromdate,
    todate,
    gameId,
  ) async {
    try {
      var data = {
        "fromDate": fromdate.toString(),
        "toDate": todate.toString(),
        "gameId": gameId,
      };

      socket.emit("getUserAccountForGame", data);

      socket.on('getAddcountDataAllResponse', (response) {
        // print("============ Counter sale = $response ");
        emit(CountersaleNettotpayStateUpdated(response));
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
      
      emit(CountersaleNettotpayStateUpdated(accountResponse));
    });
  }
}
