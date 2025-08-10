import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersalenettopay_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12CountersaleNettopayCubit
    extends Cubit<Card12CountersalenettopayState> {
  final IO.Socket socket;

  Card12CountersaleNettopayCubit({required this.socket})
    : super(Card12CountersalenettopayStateInitial());

  Future<void> initializecard12CounterSaleNettoPaySocket(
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
        emit(CCard12CountersalenettopayStateUpdated(response));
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
