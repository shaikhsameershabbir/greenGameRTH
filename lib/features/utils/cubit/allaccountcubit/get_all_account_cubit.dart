import 'package:diamond/features/utils/cubit/allaccountcubit/get_all_account_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GetAllAccountCubit extends Cubit<GetAllAccountState> {
  final IO.Socket socket;

  GetAllAccountCubit({required this.socket})
    : super(GetAllAccountStateInitial());


  Future<void> getAllAccountData(fromdate, todate) async {
    var data = {"fromDate": fromdate, "toDate": todate};

    socket.emit("getAllAccount", data);
    // socket.off("getAllAccount");
    socket.on("getAllAccountResponse", (accountResponse) {
      
      emit(GetAllAccountStateUpdated(accountResponse));
    });
  }
}
