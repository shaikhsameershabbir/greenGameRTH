import 'package:diamond/features/card16/card16game/cardgamecubits/card16counternettopay/card16_countersalenettopay_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16CountersaleNettopayCubit
    extends Cubit<Card16CountersalenettopayState> {
  final IO.Socket socket;

  Card16CountersaleNettopayCubit({required this.socket})
    : super(Card16CountersalenettopayStateInitial());

  Future<void> initializecard16CounterSaleNettoPaySocket(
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
        emit(CCard16CountersalenettopayStateUpdated(response));
      });
    } catch (e) {
      print("error in CountersaleNettotpayCubit");
    }
  }

  // Future<void> getAllAccountData(fromdate, todate) async {
  //   var data = {"fromDate": fromdate, "toDate": todate};

  //   socket.emit("getAllAccount", data);
  //   // socket.off("getAllAccount");
  //   socket.on("getAllAccountResponse", (accountResponse) {
  //     emit(CountersaleNettotpayStateUpdated(accountResponse));
  //   });
  // }
}
