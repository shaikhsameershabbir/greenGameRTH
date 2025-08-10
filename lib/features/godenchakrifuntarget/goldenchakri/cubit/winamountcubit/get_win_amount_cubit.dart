import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/golden_claim_ticket_dialog.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winamountcubit/get_win_amount_state.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class GetWinAmountCubit extends Cubit<GetWinAmountState> {
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;

  GetWinAmountCubit({required this.socket, required this.balanceCubit})
    : super(GetWinAmountInitial());

  void initializeWinAmountSocket(ticket) async {
    int winAmount;
    try {
      var data = {"ticketId": ticket};
      // print("================== Get Win Amount Loading in cubit 1 $data");
      socket.emit("getWinAmount", data);

      // print("================== Get Win Amount Loading in cubit emitted");

      socket.off("getWinAmountResponse");
      socket.on("getWinAmountResponse", (response) async {
        print(
          '=================== Get Win Amount Loading in cubit 2==============',
        );
        print(response);
        winAmount = response["winAmount"];
        if (winAmount > 0) {
          emit(GetWinAmountLoaded(winAmount));
        } else {
          emit(ZeroAmountLoaded());
          // emit(GetWinAmountLoaded(0));
          await Future.delayed(Duration(seconds: 1));
          emit(
            GetWinAmountInitial(),
          ); // Revert to initial state or another appropriate st
        }
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }

  void pressTakeAndClaimAmount(ticket) async {
    var data = {"ticketId": ticket, "gameId": 4};

    // print("===========printing data for presstake claim $data");

    socket.emit("claimTicket", data);
    final prefs = await SharedPreferences.getInstance();
    // prefs.getString("ticket_id")!;

    prefs.setString("ticket_id", "");

    socket.off("claimTicketResponse");
    socket.on("claimTicketResponse", (response) {
      // print('=================== Claim Ticket Response Loaded==============');
      // print(response);

      balanceCubit.initializeBalanceSocket();
      // emit(ClaimTicketLoaded());
      emit(GetWinAmountInitial());
    });
  }

   void claimAmount(ticket,context) async {
    // print("##############3 gettting ticket from controller $ticket");
    var data = {"ticketId": ticket, "gameId": 4};

    // print("===========printing data for presstake claim $data");

    socket.emit("claimTicket", data);
    final prefs = await SharedPreferences.getInstance();
    // prefs.getString("ticket_id")!;

    prefs.setString("ticket_id", "");

    socket.off("claimTicketResponse");
    socket.on("claimTicketResponse", (response) {
      // print('=================== Claim Ticket Response Loaded==============');
      // print(response);

      showDialog(
  context: context,
  barrierColor: Colors.transparent,
  builder: (BuildContext context) {
    return WinDialog(winData: response);
  },
);


      balanceCubit.initializeBalanceSocket();
      // emit(ClaimTicketLoaded());
      emit(GetWinAmountInitial());
    });
  }
  
}


