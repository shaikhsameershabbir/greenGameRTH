import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/golden_claim_ticket_dialog.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/green_chakri_claim_ticket_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/winamounthomepage/green_chakri_win_amount_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/greenwidgets/green_barwindkd.dart';
import 'package:diamond/features/greenchakrifuntimer/greenwidgets/green_show_dialog.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;

class GreenChakriClaimTicketCubit extends Cubit<GreenChakriClaimTicketState> {
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;
  final GreenChakriWinAmountCubit winAmountCubit;

  GreenChakriClaimTicketCubit({
    required this.socket,
    required this.balanceCubit,
    required this.winAmountCubit,
  }) : super(GrenClaimTicketInitial());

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
    try {
      var data = {"ticketId": ticket, "gameId": 5};
      if (RegExp(r'^\d{8}$').hasMatch(ticket)) {
        socket.emit("claimTicket", data);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.red,
            content: Text(
              "Invalid ticket: Ticket must be a 8-digit number",
              textAlign: TextAlign.center,
            ),
            duration: Duration(seconds: 2),
          ),
        );
      }
      // socket.emit("claimTicket", "680340");
      socket.off("claimTicketResponse");
      socket.on("claimTicketResponse", (response) {
        // print('===================green Claim Ticket Response ==============');
        // print(response);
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

          winAmountCubit.initializeWinAmountSocket(winAmount.toString());

          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return WinDialog(winData: response);
            },
          );

          // greenshowPopup(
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
          int claimAmount = response["data"]["winAmount"];
          String claimDate = response["data"]["claimDate"];

          String claimTime = response["data"]['claimTime'];
          // greenshowSuccessDialog(
          //   context,
          //   message,
          //   "",
          //   claimAmount,
          //   card16,
          //   claimDate,
          //   claimTime,
          // );
          
          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return WinDialog(winData: response);
            },
          );
        }

        if (success == false && already == false) {
          message = response["message"];
          
          showDialog(
            context: context,
            barrierColor: Colors.transparent,
            builder: (BuildContext context) {
              return WinDialog(winData: response);
            },
          );
          // greenshowSuccessDialog(context, message, "", 0, card16, "", "");
        }

        emit(GreenClaimTicketLoaded(response));
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }
}
