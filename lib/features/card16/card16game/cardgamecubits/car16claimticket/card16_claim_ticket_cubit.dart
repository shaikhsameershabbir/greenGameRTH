import 'package:diamond/features/card16/card16game/cardgamecubits/car16claimticket/card16_claim_ticket_state.dart';
import 'package:diamond/features/card16/card16game/widgets/card16_show_popup.dart';
import 'package:diamond/features/card16/card16game/widgets/card16_win_popup.dart';
import 'package:diamond/features/card16/card16game/widgets/claim_ticket_dialog.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card16ClaimTicketCubit extends Cubit<Card16ClaimTicketState> {
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;

  Card16ClaimTicketCubit({required this.socket, required this.balanceCubit})
    : super(Card16ClaimTicketStateInitial());

  void initializecard16ClaimTicketSocket(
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
      var data = {"ticketId": ticket, "gameId": 2};
      if (RegExp(r'^\d{8}$').hasMatch(ticket)) {
        socket.emit("claimTicket", data);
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
        print("Claim Ticket 16 card Response: $response");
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

          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return DCard16WinDialog(winData: response);
            },
          );

          // card16showPopup(
          //   context,
          //   ticket,
          //   screenWidth,
          //   screenHeight,
          //   winAmount,
          //   betTotal,
          //   drawTime,
          //   drawDate,
          //   winner,
          //   ticket,
          //   xvalue,
          //   balanceCubit,
          //   card16,
          //   gameid,
          // );
        }
        if (success == false && already == true) {
          message = response["data"]["message"];
          claimDate = response["data"]["claimDate"];
           String claimTime = response["data"]['claimTime'];
          int claimAmount = response["data"]["winAmount"];

          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return DCard16WinDialog(winData: response);
            },
          );
          // showCard16ClaimTicketSuccessDialog(
          //   context,
          //   message,
          //   "",
          //   claimAmount,
          //   card16,
          //   claimDate,
          //   claimTime
          // );
        }

        if (success == false && already == false) {
          message = response["message"];
          // showCard16ClaimTicketSuccessDialog(context, message, "", 0, card16,"","");
          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return DCard16WinDialog(winData: response);
            },
          );
        }

        // emit(ClaimTicketLoaded(response));
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }
}

