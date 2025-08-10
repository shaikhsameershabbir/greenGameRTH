import 'package:diamond/features/daskadam/daskadamcubit/cubit/claimticket/claim_ticket_state.dart';

import 'package:diamond/features/daskadam/widgets/barwindkd.dart';
import 'package:diamond/features/daskadam/widgets/dkd_win_dialog.dart';
import 'package:diamond/features/daskadam/widgets/show_dialog.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class ClaimTicketCubit extends Cubit<ClaimTicketState> {
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;

  ClaimTicketCubit({required this.socket, required this.balanceCubit})
    : super(ClaimTicketInitial());

  void initializeClaimTicketSocket(
    context,
    ticket,
    screenWidth,
    screenHeight,
    card16,
    gameid,
  ) async {
    String message = "";
    int winAmount;
    int betTotal;
    String drawTime;
    String drawDate;
    int winner;
    bool already;
    bool success;
    int xvalue;
    String claimDate;
    try {
      var data = {"ticketId": ticket, "gameId": 1};
      // print("------------------check 1");
      if (RegExp(r'^\d{8}$').hasMatch(ticket)) {
        socket.emit("claimTicket", data);
      // print("------------------check 2");

      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Invalid ticket: Ticket must be a 6-digit number",
              textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 2),
          ),
        );
      }
      // socket.emit("claimTicket", ticket);
      socket.off("claimTicketResponse");
      socket.on("claimTicketResponse", (response) {
        // print("Claim Ticket Response: $response");
      // print("------------------check 3");

        success = response["success"];
        already = response["already"];

        Map<String, dynamic> res = response;
        if (success == true && already == false) {
          message = response["data"]['message'];

          winAmount = response["data"]["winAmount"];

          betTotal = response["data"]["betTotal"];

          drawTime = response["data"]["drawTime"];
          drawDate = response["data"]["drawDate"];

          winner = response["data"]?["winner"];
          xvalue = response["data"]?["xValue"];

          balanceCubit.initializeBalanceSocket();

          // showDialog(
          //   context: context,
          //   barrierColor: Colors.transparent,
          //   builder: (BuildContext context) {
          //     return DkdWinDialog(winData: response);
          //   },
          // );
      // print("------------------check 4");


          showPopup(
            context,
            ticket,
            screenWidth,
            screenHeight,
            winAmount,
            betTotal,
            drawTime,
            drawDate,
            winner,
            ticket,
            xvalue,
            balanceCubit,
            card16,
            gameid,
          );
      // print("------------------check 5");

        }
        if (success == false && already == true) {
         claimDate = response["data"]['claimDate'];
         String claimTime = response["data"]['claimTime'];

          message = response["data"]["message"];
          int claimAmount = response["data"]["winAmount"];
          //  showDialog(
          //   context: context,
          //   barrierColor: Colors.transparent,
          //   builder: (BuildContext context) {
          //     return DkdWinDialog(winData: response);
          //   },
          // );
          showSuccessDialog(context, message, "", claimAmount, card16,claimDate,claimTime);
        }

        if (success == false && already == false) {
          message = response["message"];
          showSuccessDialog(context, message, "", 0, card16,"","");
          //  showDialog(
          //   context: context,
          //   barrierColor: Colors.transparent,
          //   builder: (BuildContext context) {
          //     return DkdWinDialog(winData: response);
          //   },
          // );
        }

        // emit(ClaimTicketLoaded(response));
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }
}
