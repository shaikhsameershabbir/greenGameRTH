import 'package:diamond/features/card12/card12game/cardgamecubits/car12claimticket/card12_claim_ticket_state.dart';
import 'package:diamond/features/card12/card12game/widgets/card12_claim_ticket.dart';
import 'package:diamond/features/card12/card12game/widgets/card12_show_popup.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

class Card12ClaimTicketCubit extends Cubit<Card12ClaimTicketState> {
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;

  Card12ClaimTicketCubit({required this.socket, required this.balanceCubit})
    : super(Card12ClaimTicketStateInitial());

  void initializecard12ClaimTicketSocket(
    context,
    ticket,
    screenWidth,
    screenHeight,
    card12,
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
      var data = {"ticketId": ticket, "gameId": 3};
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
      // socket.emit("claimTicket", ticket);
      socket.off("claimTicketResponse");
      socket.on("claimTicketResponse", (response) {
        // print("@@@@@222card 12 claim ticket $response");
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

          card12showPopup(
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
            card12,
            gameid,
          );
        }
        if (success == false && already == true) {
          message = response["data"]["message"];
          int claimAmount = response["data"]["winAmount"];
          String claimDate = response["data"]["claimDate"];
          
 String claimTime = response["data"]['claimTime'];
          showCard12ClaimTicketSuccessDialog(
            context,
            message,
            "",
            claimAmount,
            card12,
            claimDate,
            claimTime
          );
        }

        if (success == false && already == false) {
          message = response["message"];
          showCard12ClaimTicketSuccessDialog(context, message, "", 0, card12,"","");
        }

        // emit(ClaimTicketLoaded(response));
      });
    } catch (e) {
      // showSuccessDialog(context, message, "", 0);
    }
  }
}
