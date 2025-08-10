import 'dart:io';

import 'package:diamond/features/card12/card12game/car12print/card12_bet_print_receipt.dart';
import 'package:diamond/features/card12/card12game/car12print/single_bet_receipt_card12.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit.dart';
import 'package:diamond/features/card12/card12game/widgets/show_dialog.dart';
import 'package:diamond/features/card12/wheelstate/card12wheelstate.dart';
import 'package:diamond/features/card16/card16game/car16print/card16_bet_print_receipt.dart';
import 'package:diamond/features/card16/card16game/car16print/single_bet_receipt_card16.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/cubit/card16_last10data_cubit.dart';
import 'package:diamond/features/card16/card16game/widgets/card16_reprint.dart';
import 'package:diamond/features/card16/card16game/widgets/card16_success_dialog.dart';
import 'package:diamond/features/card16/wheelstate/card16wheelstate.dart';
// import 'package:diamond/features/daskadam/daskadamcubit/cubit/widgets/show_dialog.dart';
import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:diamond/features/daskadam/print_receipt_code/dkd_reprint_dialog.dart';
import 'package:diamond/features/daskadam/widgets/show_dialog.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/check_bet_place.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/ticket_db.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/godlenlast10data/goldenlast10data_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winamountcubit/get_win_amount_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/constants/green_wheel_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenlast10data/green_last10_data_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/forallpopup/onclickmenupopup/reprint_dialog.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:intl/intl.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

part 'auth_state.dart';

// late IO.Socket socket;
String globalusername = '';
String ticket_id = "";
late int userid;

late int isCard16Visible;
late int isCard12Visible;
late int isDkdVisible;
late int isGreenChakriVisible;
late int isGoldenChakriVisible;

class AuthCubit extends Cubit<AuthState> {
  String? _token;
  final IO.Socket socket;
  final BalanceUpdateCubit balanceCubit;
  final Card16Last10dataCubit last10datacubit;
  final Card12Last10dataCubit card12last10datacubit;
  final GetWinAmountCubit winamountcubit1;
  final GoldenLast10dataCubit goldenlast10datacubit;
  final GreenLast10DataCubit greenlast10datacubit;
  AuthCubit({
    required this.socket,
    required this.balanceCubit,
    required this.last10datacubit,
    required this.card12last10datacubit,
    required this.winamountcubit1,
    required this.goldenlast10datacubit,
    required this.greenlast10datacubit,
  }) : super(AuthInitial());
  // Initialize socket and include cookie in headers
  Future<void> initializeSocket() async {
    try {
      socket.onConnect((_) {
        emit(AuthSocketConnected());
      });

      socket.onDisconnect((_) {
        emit(AuthSocketDisconnected());
      });

      // socket.on('card16Winner', (card16Winner) {
      //   print("card16 winnner in AuthCubit $card16Winner");
      // });

      // socket.on('loginResponse', (data) {
      //   print("loginResponse - $data");

      //   if (data['success']) {
      //     emit(AuthLoginSuccess(data));
      //   } else {
      //     emit(AuthLoginFailure(data['message']));
      //   }
      // });

      // socket.on("setCookie", (cookie) async {
      //   print("Received cookie: $cookie");

      //   if (cookie['name'] == 'token' && cookie['value'] != null) {
      //     String newToken = cookie['value'];
      //     await _updateToken(newToken);
      //   }
      // });

      socket.connect();
    } catch (e) {
      emit(AuthSocketError("Socket initialization failed: ${e.toString()}"));
    }
  }

  Future<void> getTicketId() async {
    try {
      // print("===============Authcubit ticket id in getTicket before calling2");
      // final prefs = await SharedPreferences.getInstance();
      // ticket_id = prefs.getString("ticket_id")!;
      // print("===============Authcubit Windows platform executed");

      // ticket_id = (await StorageService.getData())!;  can uncomment after testing
        ticket_id = await StorageService.getData() ?? "43523433";
      // print("===============Authcubit ticket id in getTicket before calling");
      // print("===============Authcubit Windows platform executed = $ticket_id");

      winamountcubit1.initializeWinAmountSocket("$ticket_id");
    } catch (e) {
      ticket_id = await readFile();

      winamountcubit1.initializeWinAmountSocket("$ticket_id");
      // print("============== unable to fetch db ticket");
    }
  }

  Future<void> writeFile(ticket) async {
    final file = File('data.txt');
    await file.writeAsString(ticket);
  }

  Future<String> readFile() async {
    String contents = '';
    try {
      final file = File('data.txt');
      contents = await file.readAsString();
    } catch (e) {
      print("Error reading file: $e");
    }
    // print(contents);

    return contents;
  }

  Future<void> deleteFile() async {
    final file = File('data.txt');
    if (await file.exists()) {
      await file.delete();
      print('File deleted');
    } else {
      print('File does not exist');
    }
  }

  // Login method
  void login(String username, String password, String systemId) {
    emit(AuthLoading());
    try {
      final Map<String, dynamic> loginData = {
        'username': username,
        'password': password,
        'systemId': systemId,
      };
      // print("----------------------- Login Response 1--------------------");

      socket.emit('userLogin', loginData);

      socket.on('loginResponse', (data) async {
        // print("----------------------- Login Response 2--------------------");
        print("Login response - $data");

        if (data['success'] == true) {
           emit(AuthLoginSuccess(data));
          try {
            globalusername = data["username"] ?? ""; /////////// delete if errors

            balanceCubit.initializeBalanceSocket();
          } catch (e) {
            print("unable to read username");
          }

          try {
            isCard16Visible = data["cardGame16"];
            isCard12Visible = data["cardGame12"];
            isDkdVisible = data["dkd"];
            isGreenChakriVisible = data["greenChakri"];
            isGoldenChakriVisible = data["goldenChakri"];
          } catch (e) {}

          try {
            getTicketId();
          } catch (e) {}

          if (data['name'] == 'token' && data['value'] != null) {
            String newToken = data['value'];
            int userId = data["userId"];
            userid = data["userId"];
            socket.auth = {
              'token': newToken,
            }; // Update the authentication token
            var prewSocket = socket.id;
            socket.disconnect(); // Disconnect the socket

            socket.once('connect', (_) {
              var newSocket = socket.id;
              socket.emit('socketChanged', {
                'userId': userId,
                'newSocket': newSocket,
              });
            });
            await socket.connect(); // Reconnect with the updated token

            await _updateToken(newToken);
          }

          // await _updateToken(newToken);
         
          String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
          getAllAccountData(currentDate, currentDate);
        } else {
          emit(AuthLoginFailure(data['message']));
        }
      });

      // socket.on("setCookie", (cookie) async {
      //   final prefs = await SharedPreferences.getInstance();

      // });

      socket.on("cardWinner", (card16Winner) {
        // print("================= card Winnner   $card16Winner");
        // WheelState.currentWheelState = card16Winner["winner"].toString();

        emit(
          Card16WinnerLoaded(
            winner: card16Winner["winner"],
            xvalue: card16Winner["xValue"],
          ),
        );
      });

      socket.on("error", (error) {
        emit(AuthLoginFailure("Error during login: ${error.toString()}"));
      });
    } catch (e) {
      emit(AuthLoginFailure("Login failed: ${e.toString()}"));
    }
  }

  //////////////////////// get All Account Data //////////////////////
  void getAllAccountData(String fromDate, String endDate) {
    // print(
    //     "=============================== printintg all account data==============");
    var data = {"fromDate": fromDate, "toDate": endDate};

    socket.emit("getAllAccount", data);
    socket.off("getAllAccountResponse");
    socket.on("getAllAccountResponse", (accountResponse) {
      // print("========== get all account response =============");
      // print(accountResponse);
    });
  }

  // '''''''''//////////////////////////goldenwheel chakri //////////
  void increaseCurrentLoadFunction(
    key,
    currentSelectedChipNumber,
    addOrCancel,
    trueorfalse,
  ) {
    // print("increaseCurrentLoadFunction  ============== $value");
    var data = {
      "userId": userid,
      "gameId": 3,
      "bet": key,
      "value": currentSelectedChipNumber,
      addOrCancel: trueorfalse,
    };
    // print("=================priknting user id $data");
    try {
      socket.emit("increaseCurrentLoad", data);
      // balanceCubit.initializeBalanceSocket();
    } catch (e) {}
  }
  ///////////////////////////

  //////////////////// bet place 10kadam ///////////////////
  void emitConfirmBet(Map<String, dynamic> data) {
    socket.emit("confirmBet", data);

    // Remove previous event listeners to prevent multiple handlers
    socket.off("betConfirmed");

    socket.on("betConfirmed", (confirmBetResponse) async {
      if (confirmBetResponse != null) {
        // print("==================== confirm bet response ===============");
        // print(confirmBetResponse);
        balanceCubit.initializeBalanceSocket();
        await AcccountMainPageBetPrint.mainPageBetPrintReceipt(
          confirmBetResponse,
        );
      } else {}
    });
  }

  //////////////////// bet place card 12 ///////////////////
  void emitConfirmBetCard12(Map<String, dynamic> data) {
    socket.emit("confirmBet", data);

    // Remove previous event listeners to prevent multiple handlers
    socket.off("betConfirmed");

    socket.on("betConfirmed", (confirmBetResponse) async {
      if (confirmBetResponse != null) {
        // print(
        //   "==================== confirm bet response Card 12 ===============",
        // );
        // print(confirmBetResponse);
        balanceCubit.initializeBalanceSocket();
        await Card12BetPrintReceipt.card12BetPrintReceipt(confirmBetResponse);
      } else {}
    });
  }

  //////////////////// bet place golden ///////////////////
  void emitGoldenConfirmBet(Map<String, dynamic> data) {
    socket.emit("confirmBet", data);

    // Remove previous event listeners to prevent multiple handlers
    socket.off("betConfirmed");

    socket.on("betConfirmed", (confirmBetResponse) async {
      if (confirmBetResponse != null) {
        // print("==================== confirm bet response ===============");
        // print(confirmBetResponse);

        CheckBetPlace.is_betPlace = true;
        ticket_id = confirmBetResponse["ticketId"].toString();
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("ticket_id", ticket_id);

        await StorageService.saveData(ticket_id);

        balanceCubit.initializeBalanceSocket();
      } else {}
    });
  }

  ////////////////// bet place cards16 Game /////////////////
  void emitCard16ConfirmBet(Map<String, dynamic> data) {
    // print("=============== card16 emitCard16ConfirmBet ===========");
    socket.emit("confirmBet", data);

    // Remove previous event listeners to prevent multiple handlers
    socket.off("betConfirmed");

    socket.on("betConfirmed", (cardBetPlaceResponse) async {
      // print("===================== bet confirmed response ==============");
      // print(cardBetPlaceResponse);

      if (cardBetPlaceResponse != null) {
        balanceCubit.initializeBalanceSocket();
        await Card16BetPrintReceipt.card16BetPrintReceipt(cardBetPlaceResponse);
      } else {}
    });
  }

  // Future<void> _updateToken(String newToken) async {
  //   _token = newToken;
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('token', newToken);

  //   // Update socket connection with new token
  //   socket.io.options?['extraHeaders'] = {'Authorization': 'Bearer $_token'};
  //   socket.io.options?['auth'] = {'token': _token};

  //   // Reconnect socket to apply new token
  //   // socket.disconnect();
  //   socket.connect();
  // }

  // Future<void> _clearToken() async {
  //   _token = null;
  //   final prefs = await SharedPreferences.getInstance();
  //   await prefs.remove('token');

  //   // Clear token from socket connection
  //   socket.io.options?['extraHeaders'] = {};
  //   socket.io.options?['auth'] = {};
  // }

  ///////////////// my code ///////////////
  // Update token in both memory and persistent storage
  Future<void> _updateToken(String newToken) async {
    _token = newToken;
    final prefs = await SharedPreferences.getInstance();
    try {
      await prefs.clear();
    } catch (e) {}
    await prefs.setString('token', newToken);

    socket.io.options?['extraHeaders'] = {'Cookie': 'token=$_token'};
    socket.io.options?['auth'] = {'token': _token};
  }
  // // // Optionally, if you're using the token in headers for socket events:
  // // socket.io.options?['extraHeaders'] = {'Cookie': 'token=$_token'};
  // // socket.io.options?['auth'] = {'token': _token};

  void getCurrentDrawTickets(gameid) {
    // print("helllowwwwwwwwwwwww");
    var data = {"gameId": gameid};
    socket.emit("getAllTickets", data);

    // print("===================== printing ticket data out================");

    socket.on("getAllTicketsResponse", (ticketsData) {
      // print(
      //   "===================== printing ticket data  gameid$gameid================",
      // );
      // print(ticketsData);
      List<Map<String, dynamic>> formattedTickets =
          List<Map<String, dynamic>>.from(ticketsData);

      emit(AuthCurrentDrawTicketsLoaded(formattedTickets));
    });
  }

  void sendcard12CancelTicket(String ticketId, context, gameid) {
    // print("============== here is cancel Ticket data $ticketId");
    var data = {"ticketId": ticketId, "gameId": gameid};
    // print("cancel ticket data = $data");
    socket.emit("cancelTicket", data);
    socket.off("cancelTicketResponse");
    socket.on("cancelTicketResponse", (cancelTicketResponse) {
      // print("===============cancel ticket response ===========");

      // print(cancelTicketResponse);
      if (cancelTicketResponse["success"] == true) {
        balanceCubit.initializeBalanceSocket();
        showcard12SuccessDialog(
          context,
          "Ticket successfully cancelled and balance updated",
          "",
          0,
          'Fun Target',
        );
      }
    });
  }

  void sendcard16CancelTicket(String ticketId, context, gameid) {
    // print("============== here is cancel Ticket data $ticketId");
    var data = {"ticketId": ticketId, "gameId": gameid};
    // print("cancel ticket data = $data");
    socket.emit("cancelTicket", data);
    socket.off("cancelTicketResponse");
    socket.on("cancelTicketResponse", (cancelTicketResponse) {
      // print("===============cancel ticket response ===========");

      // print(cancelTicketResponse);
      if (cancelTicketResponse["success"] == true) {
        balanceCubit.initializeBalanceSocket();
        showcard16SuccessDialog(
          context,
          "Ticket successfully cancelled and balance updated",
          "",
          0,
          'Fun Target',
        );
      }
    });
  }

  void sendCancelTicket(String ticketId, context, gameid) {
    // print("============== here is cancel Ticket data $ticketId");
    var data = {"ticketId": ticketId, "gameId": gameid};
    // print("cancel ticket data = $data");
    socket.emit("cancelTicket", data);
    socket.off("cancelTicketResponse");
    socket.on("cancelTicketResponse", (cancelTicketResponse) {
      // print("===============cancel ticket response ===========");

      // print(cancelTicketResponse);
      if (cancelTicketResponse["success"] == true) {
        balanceCubit.initializeBalanceSocket();
        showSuccessDialog(
          context,
          "Ticket successfully cancelled and balance updated",
          "",
          0,
          'Fun Target',
          "",
          "",
        );
      }
    });
  }

  // reprint show 10 records reprint 1
  void getLastDKD10Bets(
    context,
    width,
    height,
    gameid,
    gamename,
    reprintMessage,
  ) {
    socket.emit("last10Bets", gameid); // game id

    socket.off("last10BetsResponse");
    socket.on("last10BetsResponse", (last10Bets) {
      List<Map<String, dynamic>> data = List<Map<String, dynamic>>.from(
        last10Bets,
      );
      reprintDKDDialog(context, width, height, data, gameid, reprintMessage);
    });
  }

  void getLastGreen10Bets(context, width, height, gameid, gamename) {
    socket.emit("last10Bets", gameid); // game id

    socket.off("last10BetsResponse");
    socket.on("last10BetsResponse", (last10Bets) {
      List<Map<String, dynamic>> data = List<Map<String, dynamic>>.from(
        last10Bets,
      );
      reprintDialog(context, width, height, data, gameid);
    });
  }

  void getLast10GoldenBets(context, width, height, gameid, gamename) {
    socket.emit("last10Bets", gameid); // game id

    socket.off("last10BetsResponse");
    socket.on("last10BetsResponse", (last10Bets) {
      List<Map<String, dynamic>> data = List<Map<String, dynamic>>.from(
        last10Bets,
      );
      reprintDialog(context, width, height, data, gameid);
    });
  }

  void getLastCard1610Bets(context, width, height, gameid, gamename) {
    socket.emit("last10Bets", gameid); // game id

    socket.off("last10BetsResponse");
    socket.on("last10BetsResponse", (last10Bets) {
      List<Map<String, dynamic>> data = List<Map<String, dynamic>>.from(
        last10Bets,
      );
      card16reprintDialog(context, width, height, data, gameid, gamename);
    });
  }

  //////////////////// last10Data card 16 /////////////////
  void getLast10ResultCard16() {
    // print("last10cards1");
    socket.emit("last10Data", 2); // game id
    // print("last10cards2");

    socket.off("last10DataResponse");
    socket.on("last10DataResponse", (last10Bets) {
      // print("last10cards 16 data loaded   @@@2$last10Bets");
      Map<String, dynamic> data = Map<String, dynamic>.from(last10Bets);

      String win = last10Bets["data"][0]["winner"].toString();
      Card16wheelstate.outerWheelState = "0$win";
      // print("last10cards 16 state loaded   @@@2$win");

      last10datacubit.initializeCard16Last10dataSocket(data);
    });
    // reprintDialog(context, width, height, data);
  }

  void getLast10ResultCard12() {
    // print("last10cards1");
    socket.emit("last10Data", 3); // game id
    // print("last10cards12");

    socket.off("last10DataResponse");
    socket.on("last10DataResponse", (last10Bets) {
      // print("carddddddd 122222 $last10Bets");
      Map<String, dynamic> data = Map<String, dynamic>.from(last10Bets);
      String win = data["data"][0]["winner"].toString();
      WheelState.outerWheelState = "$win$win";
      // print("carddddddd 122222 flash state -  ${WheelState.outerWheelState}");

      card12last10datacubit.initializeCard12Last10dataSocket(data);
    });
    // reprintDialog(context, width, height, data);
  }

  void getLast10ResultForGoldenChakri() {
    socket.emit("last10Data", 4); // game id
    // print("getLast10ResultForGoldenChakri");

    socket.off("last10DataResponse");
    socket.on("last10DataResponse", (last10Bets) {
      // print(last10Bets);
      Map<String, dynamic> data = Map<String, dynamic>.from(last10Bets);
      goldenlast10datacubit.initializelast10GoldenDataSocket(data);
    });
  }

  //////////////////// last10Data card 16 /////////////////
  void getLast10ResultGreen() {
    // print("last10cards1");
    socket.emit("last10Data", 5); // game id
    // print("last10cards2");

    socket.off("last10DataResponse");
    socket.on("last10DataResponse", (last10Bets) {
      // print("last10 data green data loaded   @@@2$last10Bets");
      Map<String, dynamic> data = Map<String, dynamic>.from(last10Bets);

      greenlast10datacubit.initializeGreenLast10dataSocket(data);
    });
    // reprintDialog(context, width, height, data);
  }
    void getLast10ResultGolden() {
    // print("last10cards1");
    socket.emit("last10Data", 4); // game id
    // print("last10cards2");

    socket.off("last10DataResponse");
    socket.on("last10DataResponse", (last10Bets) {
      // print("last10 data green data loaded   @@@2$last10Bets");
      Map<String, dynamic> data = Map<String, dynamic>.from(last10Bets);

      goldenlast10datacubit.initializelast10GoldenDataSocket(data);
    });
    // reprintDialog(context, width, height, data);
  }

  void getSingleTicketDataFromLast10BetsDKD(
    String ticket,
    int gameid,
    String reprintMessage,
  ) {
    // print("============ game ID $gameid ==============");
    var data = {"ticketId": ticket, "gameId": 1};
    socket.emit("getTicketData", ticket);
    socket.off("getTicketDataResponse");
    socket.on("getTicketDataResponse", (singleTicketData) async {
      if (singleTicketData != null) {
        if (gameid == 1) {
          print("------------- das ka dum---------");
          // await ReprintSingleTicket.printSingleTicketReceipt(singleTicketData);
          await AcccountMainPageBetPrint.mainPageBetPrintSingleTicketReceipt(
            singleTicketData,
            1,
            reprintMessage,
            "10 Ka Dam",
          );
        }
        if (gameid == 4) {
          // print("------------- fun target---------");

          await AcccountMainPageBetPrint.mainPageBetPrintSingleTicketReceipt(
            singleTicketData,
            4,
            reprintMessage,
            "Fun Target",
          );
        }
        if (gameid == 5) {
          // print("------------- fun target---------");

          await AcccountMainPageBetPrint.mainPageBetPrintSingleTicketReceipt(
            singleTicketData,
            5,
            reprintMessage,
            "Fun Timer",
          );
        }
      }
    });
  }

  void getSingleTicketDataCard16(
    String ticket,
    int gameid,
    String reprintMessage,
  ) {
    // print("============ game ID $gameid ==============");
    var data = {"ticketId": ticket, "gameId": gameid};
    socket.emit("getTicketData", ticket);
    socket.off("getTicketDataResponse");
    socket.on("getTicketDataResponse", (singleTicketData) async {
      // print("@@@@@@@@@@@@single data for $data    = ===== $singleTicketData ");
      if (singleTicketData != null) {
        if (gameid == 2) {
          // await ReprintSingleTicket.printSingleTicketReceipt(singleTicketData);
          await SingleBetReceiptCard16.card16BetPrintReceipt(
            singleTicketData,
            reprintMessage,
          );
        }

        if (gameid == 3) {
          await SingleBetReceiptCard12.card12BetPrintReceipt(singleTicketData);
        }
      }
    });
  }

  void logout() async {
    try {
      socket.emit("userLogout");
      final prefs = await SharedPreferences.getInstance();
      prefs.clear();
      emit(AuthLoggedOut());
    } catch (e) {
      emit(AuthSocketError("Logout failed: ${e.toString()}"));
    }
  }
}
