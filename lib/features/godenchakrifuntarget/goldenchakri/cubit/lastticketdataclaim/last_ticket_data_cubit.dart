import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/lastticketdataclaim/last_ticket_data_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GetLastTicketDataCubit extends Cubit<LastTicketDataState> {
  final IO.Socket socket;

  GetLastTicketDataCubit({required this.socket})
    : super(LastTicketDataInitial());

  void initializeGetLastTicketDataCubitSocket() async {
    try {
      // print('=================== Last Ticket Data cubit ==============');
      socket.emit("getLastTicketData");

      socket.off("getLastTicketDataResponse");
      socket.on("getLastTicketDataResponse", (response) {
        // print(
        //   '=================== Last Ticket Data Loading in cubit inside==============',
        // );
        // print(response);
        // winAmount = response["winAmount"];
        // emit(LastTicketDataLoaded(winAmount));
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }
}
