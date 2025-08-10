import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/car12claimticket/card12_claim_ticket_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersale_nettopay_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersalenettopay_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12drawtime/card12_draw_time_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12drawtime/card12_draw_time_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12timer/card12timer_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12timer/card12timer_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12viewresult/card12_view_result_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit_state.dart';
import 'package:diamond/features/card12/card12game/playsound/sound_manager.dart';
import 'package:diamond/features/card12/card12game/widgets/cancel_ticket.dart';
import 'package:diamond/features/card12/card12game/widgets/car12nettopa_print_receipt.dart';
import 'package:diamond/features/card12/card12game/widgets/card12_accout_table.dart';
import 'package:diamond/features/card12/card12game/widgets/card12_countersale_print_receipt.dart';
import 'package:diamond/features/card12/card12game/widgets/card12_result_dialog.dart';
import 'package:diamond/features/card12/wheelstate/card12wheelstate.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_state.dart';
import 'package:diamond/features/utils/forallpopup/onclickmenupopup/low_balance_popup.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' as clr;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:rive/rive.dart' as rive;
import 'package:sizer/sizer.dart';

class Card12GameHome extends StatefulWidget {
  final dynamic data;
  const Card12GameHome({super.key, required this.data});

  @override
  State<Card12GameHome> createState() => _HomePageState();
}

class _HomePageState extends State<Card12GameHome> {
  final TextEditingController _barcodeController = TextEditingController();

  var newUpdateData;

  int compareBalance = 0;

  List<String> cardImages = [
    "assets/cardgame/mainpageimages/wincards/1.png"
        "assets/cardgame/mainpageimages/wincards/2.png"
        "assets/cardgame/mainpageimages/wincards/3.png"
        "assets/cardgame/mainpageimages/wincards/4.png"
        "assets/cardgame/mainpageimages/wincards/5.png"
        "assets/cardgame/mainpageimages/wincards/6.png"
        "assets/cardgame/mainpageimages/wincards/7.png"
        "assets/cardgame/mainpageimages/wincards/8.png"
        "assets/cardgame/mainpageimages/wincards/9.png"
        "assets/cardgame/mainpageimages/wincards/10.png"
        "assets/cardgame/mainpageimages/wincards/11.png"
        "assets/cardgame/mainpageimages/wincards/12.png"
        "assets/cardgame/mainpageimages/wincards/13.png"
        "assets/cardgame/mainpageimages/wincards/14.png"
        "assets/cardgame/mainpageimages/wincards/15.png"
        "assets/cardgame/mainpageimages/wincards/16.png",
  ];
  List<String> shiftToFirst(List<String> list, int index) {
    if (index < 0 || index >= list.length) {
      print("Invalid index");
      return list;
    }

    // Remove the item at the given index
    String item = list.removeAt(index);

    // Insert it at the first position
    list.insert(0, item);

    return list;
  }

  bool _isPopped = false;
  String _formatTimeSeconds(int seconds) {
    final int minutes = seconds ~/ 60;
    final int remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  int machineState = 0;
  List<String> winCards1 = [
    "",
    "assets/card12/wincards2/iconL.png",
    "assets/card12/wincards2/iconB.png",
    "assets/card12/wincards2/iconC.png",
    "assets/card12/wincards2/iconF.png",

    "assets/card12/wincards2/iconL.png",
    "assets/card12/wincards2/iconB.png",
    "assets/card12/wincards2/iconC.png",
    "assets/card12/wincards2/iconF.png",

    "assets/card12/wincards2/iconL.png",
    "assets/card12/wincards2/iconB.png",
    "assets/card12/wincards2/iconC.png",
    "assets/card12/wincards2/iconF.png",
  ];

  List<String> winCards2 = [
    "",
    "assets/card12/wincards2/1.png",
    "assets/card12/wincards2/1.png",
    "assets/card12/wincards2/1.png",
    "assets/card12/wincards2/1.png",
    "assets/card12/wincards2/2.png",
    "assets/card12/wincards2/2.png",
    "assets/card12/wincards2/2.png",
    "assets/card12/wincards2/2.png",
    "assets/card12/wincards2/3.png",
    "assets/card12/wincards2/3.png",
    "assets/card12/wincards2/3.png",
    "assets/card12/wincards2/3.png",
  ];

  int cardA1 = 0;
  int cardA2 = 0;
  int cardA3 = 0;
  int cardA4 = 0;
  int cardK5 = 0;
  int cardK6 = 0;
  int cardK7 = 0;
  int cardK8 = 0;
  int cardQ9 = 0;
  int cardQ10 = 0;
  int cardQ11 = 0;
  int cardQ12 = 0;
  int cardJ13 = 0;
  int cardJ14 = 0;
  int cardJ15 = 0;
  int cardJ16 = 0;

  int heart_play = 0;
  int ace_play = 0;
  int diamond_play = 0;
  int spade = 0;

  int all_A = 0;
  int all_K = 0;
  int all_Q = 0;
  int all_J = 0;

  int finalCardResult = 0;
  countFinalResult() {
    try {
      setState(() {
        finalCardResult =
            cardA1 +
            cardA2 +
            cardA3 +
            cardA4 +
            cardK5 +
            cardK6 +
            cardK7 +
            cardK8 +
            cardQ9 +
            cardQ10 +
            cardQ11 +
            cardQ12 +
            cardJ13 +
            cardJ14 +
            cardJ15 +
            cardJ16;

        if (finalCardResult < 0) {
          setState(() {
            finalCardResult = 0;
          });
        }
        // print("printing final result $finalCardResult");
      });
    } catch (e) {
      print("Error in countFinalResult()");
    }
  }

  void clearAllData1() {
    cardA1 = 0;
    cardA2 = 0;
    cardA3 = 0;
    cardA4 = 0;
    cardK5 = 0;
    cardK6 = 0;
    cardK7 = 0;
    cardK8 = 0;
    cardQ9 = 0;
    cardQ10 = 0;
    cardQ11 = 0;
    cardQ12 = 0;
    cardJ13 = 0;
    cardJ14 = 0;
    cardJ15 = 0;
    cardJ16 = 0;

    heart_play = 0;
    ace_play = 0;
    diamond_play = 0;
    spade = 0;

    all_A = 0;
    all_K = 0;
    all_Q = 0;
    all_J = 0;

    finalCardResult = 0;
  }

  void clearAllData() {
    setState(() {
      cardA1 = 0;
      cardA2 = 0;
      cardA3 = 0;
      cardA4 = 0;
      cardK5 = 0;
      cardK6 = 0;
      cardK7 = 0;
      cardK8 = 0;
      cardQ9 = 0;
      cardQ10 = 0;
      cardQ11 = 0;
      cardQ12 = 0;
      cardJ13 = 0;
      cardJ14 = 0;
      cardJ15 = 0;
      cardJ16 = 0;

      heart_play = 0;
      ace_play = 0;
      diamond_play = 0;
      spade = 0;

      all_A = 0;
      all_K = 0;
      all_Q = 0;
      all_J = 0;

      finalCardResult = 0;
    });
  }

  double width = 0;
  double height = 0;

  int currentValueOfChip = 0;
  int chipsSelectedIndex = -1; // No chip selected initially

  void selectChip(int index) {
    setState(() {
      chipsSelectedIndex = index; // Set selected chip index
      currentValueOfChip = chipsSelectedIndex;
    });
  }

  @override
  void initState() {
    context.read<AuthCubit>().getLast10ResultCard12();

    context.read<Card12DrawTimeCubit>().initializeDrawTimeSocket();
    currentState = WheelState.outerWheelState;
    // print("@@@@@@@@@@@@@print wheel state in card 12");
    // print("------------${WheelState.outerWheelState}");

    _loadStateMachine();
    // _spinWheel();

    context.read<BalanceUpdateCubit>().initializeBalanceSocket();

    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        newUpdateData = widget.data;
      });
      if (!WheelState.hasCard12Navigated) {
        WheelState.hasCard12Navigated = true;

        Future.delayed(Duration(milliseconds: 3000), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => Card12GameHome(data: widget.data),
            ),
          );
        });
      }
    });
  }

  ////////////////////////////////// Rive Animation //////////////////////////////////
  rive.StateMachineController? controller;
  rive.SMIInput<bool>? spinTrigger;
  String currentState = "";
  rive.Artboard? _artboard;

  void _onRiveInit(rive.Artboard artboard) {
    _artboard = artboard;
    _loadStateMachine();
    _changeToState(currentState);
  }

  void _loadStateMachine() {
    if (_artboard == null) return;

    // Remove existing controller if any
    if (controller != null) {
      _artboard!.removeController(controller!);
      controller!.dispose();
    }

    // Load new controller
    controller = rive.StateMachineController.fromArtboard(
      _artboard!,
      "${currentState}",
    );
    if (controller != null) {
      _artboard!.addController(controller!);
      spinTrigger =
          controller!.findInput<bool>('Trigger ${currentState}')
              as rive.SMIInput<bool>;
    }
  }

  void _spinWheel() {
    if (spinTrigger != null) {
      spinTrigger!.value = true;

      // Reset trigger after animation
      Future.delayed(const Duration(milliseconds: 100), () {
        spinTrigger!.value = false;
      });
    }
  }

  void _changeToState(String state) {
    // print("whell is loading1");
    currentState = state;
    // print("whell is loading2");
    _loadStateMachine();
    // print("whell is loading3");

    _spinWheel();
    // print("whell is loading4");
  }

  void _changeToState1(String state) {
    // print("##################################hellooooow");
    SoundManager.playSound();
    currentState = state;
    _loadStateMachine();
    _spinWheel();
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void onDialogClosed(BuildContext context) {
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          // Get the screen width and height
          double screenWidth = constraints.maxWidth;
          double screenHeight = constraints.maxHeight;
          bool isSmallScreen = screenWidth <= 1024 && screenHeight <= 768;

          return Container(
            width: screenWidth,
            height: screenHeight,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/login/bg.jpeg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                ///////////////////// first Column //////////////////////////////////////
                Flexible(
                  flex: 2,
                  child: Container(
                    // margin: EdgeInsets.only(top: 20),
                    padding: EdgeInsets.all(15),
                    height: screenHeight,
                    width: screenWidth * 0.4,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width:
                                      screenWidth *
                                      0.12, // Image width is based on screen width
                                  // height: screenWidth * 0.009,
                                  child: Image.asset(
                                    "assets/cardgame/mainpageimages/gameid.png",
                                    fit:
                                        BoxFit
                                            .cover, // Ensure the image doesn't overflow
                                  ),
                                ),
                                BlocBuilder<AuthCubit, AuthState>(
                                  builder: (context, authState) {
                                    if (authState is AuthLoginSuccess) {
                                      Map<String, dynamic> data =
                                          authState.userData;

                                      return Text(
                                        "GAME ID - ",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.sp,
                                          fontWeight:
                                              FontWeight
                                                  .bold, // You can adjust style as needed
                                        ),
                                      );
                                    } else {
                                      return Text(
                                        "GAME ID - $globalusername",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.sp,
                                          fontWeight:
                                              FontWeight
                                                  .bold, // You can adjust style as needed
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width:
                                      screenWidth *
                                      0.12, // Image width is based on screen width
                                  // height: screenWidth * 0.009,
                                  child: Image.asset(
                                    "assets/cardgame/mainpageimages/gameid.png",
                                    fit:
                                        BoxFit
                                            .cover, // Ensure the image doesn't overflow
                                  ),
                                ),
                                BlocBuilder<
                                  Card12DrawTimeCubit,
                                  Card12DrawTimeState
                                >(
                                  builder: (context, state) {
                                    if (state is Card12DrawTimeLoaded) {
                                      return Text(
                                        "DRAW ${state.drawTime}", // Display time from state
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                          color: Colors.white,
                                        ),
                                      );
                                    }
                                    return Text(
                                      "Loading...",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13.sp,
                                        color: Colors.white,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        isSmallScreen
                            ? Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Container(
                                      // padding: EdgeInsets.all(40),
                                      width: screenWidth * 0.4,
                                      decoration: BoxDecoration(
                                        // shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/cardgame/mainpageimages/outerwheel.png",
                                          ),
                                        ),
                                      ),

                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          //  _changeToState1();
                                          BlocBuilder<
                                            Card12winnerCubit,
                                            Card12winnerState
                                          >(
                                            builder: (context, winnerState) {
                                              if (winnerState
                                                  is Card12winnerStateUpdated) {
                                                return BlocBuilder<
                                                  Card12timerCubit,
                                                  Card12timerState
                                                >(
                                                  builder: (
                                                    context,
                                                    timerState,
                                                  ) {
                                                    if (timerState
                                                        is Card12timerStateUpdated) {
                                                      if (int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) ==
                                                          1) {
                                                        print(
                                                          "winner card 12 ${winnerState.winner}",
                                                        );
                                                        WheelState
                                                                .outerWheelState =
                                                            "${winnerState.winner}${winnerState.winner}";
                                                        _changeToState1(
                                                          winnerState.winner
                                                              .toString(),
                                                        );
                                                        // _changeToState1(
                                                        //     winnerState.winner);

                                                        return Positioned(
                                                          top: 77,
                                                          child: Container(
                                                            width:
                                                                screenWidth *
                                                                0.6,
                                                            height:
                                                                screenHeight *
                                                                0.6,
                                                            decoration:
                                                                BoxDecoration(
                                                                  shape:
                                                                      BoxShape
                                                                          .circle,
                                                                ),
                                                            child: rive
                                                                .RiveAnimation.asset(
                                                              "assets/card12/lucky_12.riv",
                                                              fit:
                                                                  BoxFit
                                                                      .contain,
                                                              onInit:
                                                                  _onRiveInit,
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      return Positioned(
                                                        top: 77,
                                                        child: Container(
                                                          width:
                                                              screenWidth * 0.6,
                                                          height:
                                                              screenHeight *
                                                              0.6,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      return Positioned(
                                                        top: 77,
                                                        child: Container(
                                                          width:
                                                              screenWidth * 0.6,
                                                          height:
                                                              screenHeight *
                                                              0.6,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                );
                                              }
                                              return BlocBuilder<
                                                Card12timerCubit,
                                                Card12timerState
                                              >(
                                                builder: (context, timerState) {
                                                  if (timerState
                                                      is Card12timerStateUpdated) {
                                                    if (int.parse(
                                                          timerState.seconds
                                                              .toString(),
                                                        ) ==
                                                        1) {
                                                      // _changeToState1(1);

                                                      return Positioned(
                                                        top: 77,
                                                        child: Container(
                                                          width:
                                                              screenWidth * 0.6,
                                                          height:
                                                              screenHeight *
                                                              0.6,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    }

                                                    return Positioned(
                                                      top: 77,
                                                      child: Container(
                                                        width:
                                                            screenWidth * 0.6,
                                                        height:
                                                            screenHeight * 0.6,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape:
                                                                  BoxShape
                                                                      .circle,
                                                            ),
                                                        child: rive
                                                            .RiveAnimation.asset(
                                                          "assets/card12/lucky_12.riv",
                                                          fit: BoxFit.contain,
                                                          onInit: _onRiveInit,
                                                        ),
                                                      ),
                                                    );
                                                  } else {
                                                    return Positioned(
                                                      top: 77,
                                                      child: Container(
                                                        width:
                                                            screenWidth * 0.6,
                                                        height:
                                                            screenHeight * 0.6,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape:
                                                                  BoxShape
                                                                      .circle,
                                                            ),
                                                        child: rive
                                                            .RiveAnimation.asset(
                                                          "assets/card12/lucky_12.riv",
                                                          fit: BoxFit.contain,
                                                          onInit: _onRiveInit,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            },
                                          ),

                                          BlocBuilder<
                                            Card12timerCubit,
                                            Card12timerState
                                          >(
                                            builder: (context, timerState) {
                                              if (timerState
                                                  is Card12timerStateUpdated) {
                                                if (int.parse(
                                                      timerState.seconds
                                                          .toString(),
                                                    ) <=
                                                    294) {
                                                  // Future.delayed(Duration(seconds: 7));
                                                  _isPopped = true;

                                                  // context
                                                  //     .read<AuthCubit>()
                                                  //     .getLast10DataCard12();
                                                  if (timerState.seconds <=
                                                          294 &&
                                                      timerState.seconds >
                                                          293) {
                                                    context
                                                        .read<AuthCubit>()
                                                        .getLast10ResultCard12();
                                                    context
                                                        .read<
                                                          Card12DrawTimeCubit
                                                        >()
                                                        .initializeDrawTimeSocket();
                                                  }
                                                  if (int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) <
                                                          294 &&
                                                      int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) >
                                                          4) {
                                                    _isPopped = true;
                                                    return Positioned(
                                                      top: screenHeight * 0.31,
                                                      child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          Container(
                                                            width:
                                                                screenWidth *
                                                                0.18,
                                                            height:
                                                                screenHeight *
                                                                0.18,
                                                            child: Image.asset(
                                                              fit:
                                                                  BoxFit
                                                                      .contain,
                                                              "assets/cardgame/mainpageimages/wheel centre.png",
                                                            ),
                                                          ),
                                                          BlocBuilder<
                                                            Card12winnerCubit,
                                                            Card12winnerState
                                                          >(
                                                            builder: (
                                                              context,
                                                              winState,
                                                            ) {
                                                              if (winState
                                                                  is Card12winnerStateUpdated) {
                                                                int index =
                                                                    int.parse(
                                                                      winState
                                                                          .winner,
                                                                    );
                                                                machineState =
                                                                    index;
                                                                _isPopped =
                                                                    true;

                                                                if (int.parse(
                                                                      timerState
                                                                          .seconds
                                                                          .toString(),
                                                                    ) <=
                                                                    293) {
                                                                  _isPopped =
                                                                      true;
                                                                }

                                                                return AnimatedScale(
                                                                  scale:
                                                                      _isPopped
                                                                          ? 1.2
                                                                          : 0.0,
                                                                  duration:
                                                                      Duration(
                                                                        milliseconds:
                                                                            300,
                                                                      ),
                                                                  curve:
                                                                      Curves
                                                                          .easeOutBack, // Smooth pop-out effect
                                                                  child: Column(
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            width:
                                                                                screenWidth *
                                                                                0.018,
                                                                            "${winCards2[index]}", ////
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                2,
                                                                          ),
                                                                          Image.asset(
                                                                            winCards1[index],
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            width:
                                                                                screenWidth *
                                                                                0.025,
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                            2,
                                                                      ),
                                                                      int.parse(
                                                                                winState.xvalue,
                                                                              ) <
                                                                              2
                                                                          ? Container()
                                                                          : Container(
                                                                            width:
                                                                                30,
                                                                            height:
                                                                                25,
                                                                            color: Color(
                                                                              0xFF3c1859,
                                                                            ),
                                                                            child: Text(
                                                                              "${winState.xvalue}X",
                                                                              style: TextStyle(
                                                                                fontWeight:
                                                                                    FontWeight.bold,
                                                                                color:
                                                                                    Colors.red,
                                                                                fontSize:
                                                                                    13,
                                                                              ),
                                                                              textAlign:
                                                                                  TextAlign.center,
                                                                            ),
                                                                          ),
                                                                    ],
                                                                  ),
                                                                );
                                                              } else {
                                                                _isPopped =
                                                                    true;
                                                                return Container();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }
                                                }
                                                return Positioned(
                                                  top: screenHeight * 0.31,
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Container(
                                                        width:
                                                            screenWidth * 0.18,
                                                        height:
                                                            screenHeight * 0.18,
                                                        child: Image.asset(
                                                          fit: BoxFit.contain,
                                                          "assets/cardgame/mainpageimages/wheel centre.png",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }
                                              _isPopped = true;
                                              return Positioned(
                                                top: screenHeight * 0.31,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    Container(
                                                      width: screenWidth * 0.18,
                                                      height:
                                                          screenHeight * 0.18,
                                                      child: Image.asset(
                                                        fit: BoxFit.contain,
                                                        "assets/cardgame/mainpageimages/wheel centre.png",
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            : Expanded(
                              child: Column(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: EdgeInsets.only(left: 10),
                                      width: screenWidth * 0.4,
                                      decoration: BoxDecoration(
                                        // shape: BoxShape.circle,
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/cardgame/mainpageimages/outerwheel.png",
                                          ),
                                          fit: BoxFit.contain,
                                        ),
                                      ),

                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          //  _changeToState1();
                                          BlocBuilder<
                                            Card12winnerCubit,
                                            Card12winnerState
                                          >(
                                            builder: (context, winnerState) {
                                              if (winnerState
                                                  is Card12winnerStateUpdated) {
                                                return BlocBuilder<
                                                  Card12timerCubit,
                                                  Card12timerState
                                                >(
                                                  builder: (
                                                    context,
                                                    timerState,
                                                  ) {
                                                    if (timerState
                                                        is Card12timerStateUpdated) {
                                                      if (int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) ==
                                                          1) {
                                                        // print("big screen executed @@@@@222222222222222");
                                                        print(
                                                          "winner card 12 ${winnerState.winner}",
                                                        );
                                                        WheelState
                                                                .outerWheelState =
                                                            "${winnerState.winner}${winnerState.winner}";
                                                        _changeToState1(
                                                          winnerState.winner
                                                              .toString(),
                                                        );
                                                        // _changeToState1(
                                                        //     winnerState.winner);

                                                        return Positioned(
                                                          top:
                                                              isSmallScreen
                                                                  ? 40
                                                                  : 16.4,
                                                          child: Container(
                                                            width:
                                                                isSmallScreen
                                                                    ? screenWidth *
                                                                        0.7
                                                                    : screenWidth *
                                                                        0.7,
                                                            height:
                                                                isSmallScreen
                                                                    ? screenHeight *
                                                                        0.7
                                                                    : screenHeight *
                                                                        0.76,
                                                            decoration:
                                                                BoxDecoration(
                                                                  shape:
                                                                      BoxShape
                                                                          .circle,
                                                                ),
                                                            child: rive
                                                                .RiveAnimation.asset(
                                                              "assets/card12/lucky_12.riv",
                                                              fit:
                                                                  BoxFit
                                                                      .contain,
                                                              onInit:
                                                                  _onRiveInit,
                                                            ),
                                                          ),
                                                        );
                                                      }

                                                      return Positioned(
                                                        top:
                                                            isSmallScreen
                                                                ? 40
                                                                : 16.4,
                                                        child: Container(
                                                          width:
                                                              isSmallScreen
                                                                  ? screenWidth *
                                                                      0.7
                                                                  : screenWidth *
                                                                      0.7,
                                                          height:
                                                              isSmallScreen
                                                                  ? screenHeight *
                                                                      0.7
                                                                  : screenHeight *
                                                                      0.76,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      return Positioned(
                                                        top:
                                                            isSmallScreen
                                                                ? 40
                                                                : 16.4,
                                                        child: Container(
                                                          width:
                                                              isSmallScreen
                                                                  ? screenWidth *
                                                                      0.7
                                                                  : screenWidth *
                                                                      0.7,
                                                          height:
                                                              isSmallScreen
                                                                  ? screenHeight *
                                                                      0.7
                                                                  : screenHeight *
                                                                      0.76,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                );
                                              }
                                              return BlocBuilder<
                                                Card12timerCubit,
                                                Card12timerState
                                              >(
                                                builder: (context, timerState) {
                                                  if (timerState
                                                      is Card12timerStateUpdated) {
                                                    if (int.parse(
                                                          timerState.seconds
                                                              .toString(),
                                                        ) ==
                                                        1) {
                                                      // _changeToState1(1);

                                                      return Positioned(
                                                        top:
                                                            isSmallScreen
                                                                ? 40
                                                                : 16.4,
                                                        child: Container(
                                                          width:
                                                              isSmallScreen
                                                                  ? screenWidth *
                                                                      0.7
                                                                  : screenWidth *
                                                                      0.7,
                                                          height:
                                                              isSmallScreen
                                                                  ? screenHeight *
                                                                      0.7
                                                                  : screenHeight *
                                                                      0.76,
                                                          decoration:
                                                              BoxDecoration(
                                                                shape:
                                                                    BoxShape
                                                                        .circle,
                                                              ),
                                                          child: rive
                                                              .RiveAnimation.asset(
                                                            "assets/card12/lucky_12.riv",
                                                            fit: BoxFit.contain,
                                                            onInit: _onRiveInit,
                                                          ),
                                                        ),
                                                      );
                                                    }

                                                    return Positioned(
                                                      top:
                                                          isSmallScreen
                                                              ? 40
                                                              : 16.4,
                                                      child: Container(
                                                        width:
                                                            isSmallScreen
                                                                ? screenWidth *
                                                                    0.7
                                                                : screenWidth *
                                                                    0.7,
                                                        height:
                                                            isSmallScreen
                                                                ? screenHeight *
                                                                    0.7
                                                                : screenHeight *
                                                                    0.76,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape:
                                                                  BoxShape
                                                                      .circle,
                                                            ),
                                                        child: rive
                                                            .RiveAnimation.asset(
                                                          "assets/card12/lucky_12.riv",
                                                          fit: BoxFit.contain,
                                                          onInit: _onRiveInit,
                                                        ),
                                                      ),
                                                    );
                                                  } else {
                                                    return Positioned(
                                                      top:
                                                          isSmallScreen
                                                              ? 40
                                                              : 16.4,
                                                      child: Container(
                                                        width:
                                                            isSmallScreen
                                                                ? screenWidth *
                                                                    0.7
                                                                : screenWidth *
                                                                    0.7,
                                                        height:
                                                            isSmallScreen
                                                                ? screenHeight *
                                                                    0.7
                                                                : screenHeight *
                                                                    0.76,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape:
                                                                  BoxShape
                                                                      .circle,
                                                            ),
                                                        child: rive
                                                            .RiveAnimation.asset(
                                                          "assets/card12/lucky_12.riv",
                                                          fit: BoxFit.contain,
                                                          onInit: _onRiveInit,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            },
                                          ),

                                          BlocBuilder<
                                            Card12timerCubit,
                                            Card12timerState
                                          >(
                                            builder: (context, timerState) {
                                              if (timerState
                                                  is Card12timerStateUpdated) {
                                                if (int.parse(
                                                      timerState.seconds
                                                          .toString(),
                                                    ) <=
                                                    294) {
                                                  // Future.delayed(Duration(seconds: 7));
                                                  _isPopped = true;

                                                  // context
                                                  //     .read<AuthCubit>()
                                                  //     .getLast10DataCard12();
                                                  if (timerState.seconds <=
                                                          294 &&
                                                      timerState.seconds >
                                                          293) {
                                                    context
                                                        .read<AuthCubit>()
                                                        .getLast10ResultCard12();
                                                    context
                                                        .read<
                                                          Card12DrawTimeCubit
                                                        >()
                                                        .initializeDrawTimeSocket();
                                                  }
                                                  if (int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) <
                                                          294 &&
                                                      int.parse(
                                                            timerState.seconds
                                                                .toString(),
                                                          ) >
                                                          4) {
                                                    _isPopped = true;
                                                    return Positioned(
                                                      top: screenHeight * 0.31,
                                                      child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          Container(
                                                            width:
                                                                screenWidth *
                                                                0.18,
                                                            height:
                                                                screenHeight *
                                                                0.18,
                                                            child: Image.asset(
                                                              fit:
                                                                  BoxFit
                                                                      .contain,
                                                              "assets/cardgame/mainpageimages/wheel centre.png",
                                                            ),
                                                          ),
                                                          BlocBuilder<
                                                            Card12winnerCubit,
                                                            Card12winnerState
                                                          >(
                                                            builder: (
                                                              context,
                                                              winState,
                                                            ) {
                                                              if (winState
                                                                  is Card12winnerStateUpdated) {
                                                                int index =
                                                                    int.parse(
                                                                      winState
                                                                          .winner,
                                                                    );
                                                                machineState =
                                                                    index;
                                                                _isPopped =
                                                                    true;

                                                                if (int.parse(
                                                                      timerState
                                                                          .seconds
                                                                          .toString(),
                                                                    ) <=
                                                                    293) {
                                                                  _isPopped =
                                                                      true;
                                                                }

                                                                return AnimatedScale(
                                                                  scale:
                                                                      _isPopped
                                                                          ? 1.2
                                                                          : 0.0,
                                                                  duration:
                                                                      Duration(
                                                                        milliseconds:
                                                                            300,
                                                                      ),
                                                                  curve:
                                                                      Curves
                                                                          .easeOutBack, // Smooth pop-out effect
                                                                  child: Column(
                                                                    children: [
                                                                      Row(
                                                                        children: [
                                                                          Image.asset(
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            width:
                                                                                screenWidth *
                                                                                0.018,
                                                                            "${winCards2[index]}",
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                2,
                                                                          ),
                                                                          Image.asset(
                                                                            fit:
                                                                                BoxFit.contain,
                                                                            width:
                                                                                screenWidth *
                                                                                0.025,
                                                                            winCards1[index],
                                                                          ),
                                                                        ],
                                                                      ),
                                                                      SizedBox(
                                                                        height:
                                                                            2,
                                                                      ),
                                                                      int.parse(
                                                                                winState.xvalue,
                                                                              ) <
                                                                              2
                                                                          ? Container()
                                                                          : Container(
                                                                            width:
                                                                                30,
                                                                            height:
                                                                                25,
                                                                            color: Color(
                                                                              0xFF3c1859,
                                                                            ),
                                                                            child: Text(
                                                                              "${winState.xvalue}X",
                                                                              style: TextStyle(
                                                                                fontWeight:
                                                                                    FontWeight.bold,
                                                                                color:
                                                                                    Colors.red,
                                                                                fontSize:
                                                                                    13,
                                                                              ),
                                                                              textAlign:
                                                                                  TextAlign.center,
                                                                            ),
                                                                          ),
                                                                    ],
                                                                  ),
                                                                );
                                                              } else {
                                                                _isPopped =
                                                                    true;
                                                                return Container();
                                                              }
                                                            },
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  }
                                                }
                                                return Positioned(
                                                  top: screenHeight * 0.31,
                                                  child: Stack(
                                                    alignment: Alignment.center,
                                                    children: [
                                                      Container(
                                                        width:
                                                            screenWidth * 0.18,
                                                        height:
                                                            screenHeight * 0.18,
                                                        child: Image.asset(
                                                          fit: BoxFit.contain,
                                                          "assets/cardgame/mainpageimages/wheel centre.png",
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              }
                                              _isPopped = true;
                                              return Positioned(
                                                top: screenHeight * 0.31,
                                                child: Stack(
                                                  alignment: Alignment.center,
                                                  children: [
                                                    Container(
                                                      width: screenWidth * 0.18,
                                                      height:
                                                          screenHeight * 0.18,
                                                      child: Image.asset(
                                                        fit: BoxFit.contain,
                                                        "assets/cardgame/mainpageimages/wheel centre.png",
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        SizedBox(height: 5),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      height: screenHeight * 0.07,
                                      "assets/cardgame/mainpageImages/placeyourchips.png",
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      // color: Colors.yellow,
                                      child: Stack(
                                        alignment: Alignment.centerLeft,
                                        children: [
                                          Image.asset(
                                            height: screenHeight * 0.07,
                                            "assets/cardgame/mainpageImages/playtextbox.png",
                                          ),
                                          Text(
                                            "Play - $finalCardResult",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Container(
                                      // color: Colors.yellow,
                                      child: Stack(
                                        alignment: Alignment.centerLeft,
                                        children: [
                                          Image.asset(
                                            height: screenHeight * 0.07,
                                            "assets/cardgame/mainpageImages/wintextbox.png",
                                          ),
                                          Text(
                                            "Win - 0",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                ///////////////////// Second Column //////////////////////////////////////
                Flexible(
                  flex: 2,
                  child: Container(
                    // color: Colors.red,
                    // margin: EdgeInsets.only(top: 55),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    height: screenHeight,
                    width: screenWidth * 0.4,
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Container(
                          height: screenHeight * 0.08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: screenWidth * 0.14,
                                    child: Image.asset(
                                      "assets/cardgame/mainpageimages/gameid.png",
                                      fit:
                                          BoxFit
                                              .cover, // Ensure the image doesn't overflow
                                    ),
                                  ),
                                  BlocBuilder<
                                    BalanceUpdateCubit,
                                    BalanceUpdateState
                                  >(
                                    builder: (context, state) {
                                      return Text(
                                        state is BalanceLoaded
                                            ? "BALANCE: ${state.balance}"
                                            : "BALANCE: loading...",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(width: 4),
                              GestureDetector(
                                onTap: () {
                                  String currentDate = DateFormat(
                                    'yyyy-MM-dd',
                                  ).format(DateTime.now());

                                  context
                                      .read<Card12CountersaleNettopayCubit>()
                                      .initializecard12CounterSaleNettoPaySocket(
                                        currentDate,
                                        currentDate,
                                        3,
                                      );

                                  showAccountPopup(
                                    context,
                                    screenWidth,
                                    screenHeight,
                                  );
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: screenWidth * 0.04,
                                      height: screenHeight * 0.04,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Image.asset(
                                        "assets/cardgame/mainpageimages/gameid.png",
                                        fit:
                                            BoxFit
                                                .fill, // Ensure the image doesn't overflow
                                      ),
                                    ),
                                    Text(
                                      "INFO",
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // SizedBox(width: screenWidth * 0.01),
                              GestureDetector(
                                onTap: () {
                                  context
                                      .read<AuthCubit>()
                                      .getCurrentDrawTickets(3);

                                  card12cancelDialog(
                                    context,
                                    screenWidth,
                                    screenHeight,
                                    onDialogClosed,
                                  );
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      width: screenWidth * 0.1,
                                      height: screenHeight * 0.05,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Image.asset(
                                        "assets/card12/CANCEL.png",
                                        fit:
                                            BoxFit
                                                .contain, // Ensure the image doesn't overflow
                                      ),
                                    ),
                                    // Text(
                                    //   "CANCEL ",
                                    //   style: TextStyle(
                                    //     fontSize: 15,
                                    //     color: Colors.white,
                                    //     fontWeight: FontWeight.bold,
                                    //   ),
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 20),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              BlocBuilder<Card12timerCubit, Card12timerState>(
                                builder: (context, timerS) {
                                  if (timerS is Card12timerStateUpdated) {
                                    if (timerS.seconds < 11) {
                                      currentValueOfChip = 0;
                                      heart_play = 0;
                                      ace_play = 0;
                                      diamond_play = 0;
                                      spade = 0;
                                      clearAllData1();
                                    }
                                  }
                                  return Container(
                                    // height: screenHeight * 0.4,
                                    // width: screenWidth * 0.345,
                                    // color: Colors.cyan,
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          height: screenHeight * 0.115,
                                          child: Row(
                                            children: [
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      heart_play +=
                                                          currentValueOfChip;
                                                      cardA1 +=
                                                          currentValueOfChip;
                                                      cardK5 +=
                                                          currentValueOfChip;
                                                      cardQ9 +=
                                                          currentValueOfChip;
                                                      cardJ13 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {}
                                                },
                                                totalValue: heart_play,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/heart play.png",
                                                isText: "Heart Play",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      ace_play +=
                                                          currentValueOfChip;

                                                      cardA2 +=
                                                          currentValueOfChip;
                                                      cardK6 +=
                                                          currentValueOfChip;
                                                      cardQ10 +=
                                                          currentValueOfChip;
                                                      cardJ14 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {}
                                                },
                                                totalValue: ace_play,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/ace play.png",
                                                isText: "All Spade",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      diamond_play +=
                                                          currentValueOfChip;
                                                      cardA3 +=
                                                          currentValueOfChip;
                                                      cardK7 +=
                                                          currentValueOfChip;
                                                      cardQ11 +=
                                                          currentValueOfChip;
                                                      cardJ15 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                    print("left press ");
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    print("Right press ");
                                                  }
                                                },
                                                totalValue: diamond_play,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/diamond play.png",
                                                isText: "All Diamond",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      spade +=
                                                          currentValueOfChip;
                                                      cardA4 +=
                                                          currentValueOfChip;
                                                      cardK8 +=
                                                          currentValueOfChip;
                                                      cardQ12 +=
                                                          currentValueOfChip;
                                                      cardJ16 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {}
                                                },
                                                totalValue: spade,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/spade play.png",
                                                isText: "All Club",
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 15),
                                        // SizedBox(
                                        //   height: screenHeight * 0.115,
                                        //   child: Row(
                                        //     children: [
                                        //       cardsWidget(
                                        //         event: (
                                        //           PointerDownEvent event,
                                        //         ) {
                                        //           if (event.buttons ==
                                        //               kPrimaryMouseButton) {
                                        //             setState(() {
                                        //               cardA1 +=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           } else if (event.buttons ==
                                        //               kSecondaryMouseButton) {
                                        //             setState(() {
                                        //               cardA1 -=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           }
                                        //         },
                                        //         totalValue: cardA1,
                                        //         image:
                                        //             "assets/cardgame/mainpageimages/cards/1.png",
                                        //       ),
                                        //       cardsWidget(
                                        //         event: (
                                        //           PointerDownEvent event,
                                        //         ) {
                                        //           if (event.buttons ==
                                        //               kPrimaryMouseButton) {
                                        //             setState(() {
                                        //               cardA2 +=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           } else if (event.buttons ==
                                        //               kSecondaryMouseButton) {
                                        //             setState(() {
                                        //               cardA2 -=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           }
                                        //         },
                                        //         totalValue: cardA2,
                                        //         image:
                                        //             "assets/cardgame/mainpageimages/cards/2.png",
                                        //       ),
                                        //       cardsWidget(
                                        //         event: (
                                        //           PointerDownEvent event,
                                        //         ) {
                                        //           if (event.buttons ==
                                        //               kPrimaryMouseButton) {
                                        //             setState(() {
                                        //               cardA3 +=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           } else if (event.buttons ==
                                        //               kSecondaryMouseButton) {
                                        //             setState(() {
                                        //               cardA3 -=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           }
                                        //         },
                                        //         totalValue: cardA3,
                                        //         image:
                                        //             "assets/cardgame/mainpageimages/cards/3.png",
                                        //       ),
                                        //       cardsWidget(
                                        //         event: (
                                        //           PointerDownEvent event,
                                        //         ) {
                                        //           if (event.buttons ==
                                        //               kPrimaryMouseButton) {
                                        //             setState(() {
                                        //               cardA4 +=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           } else if (event.buttons ==
                                        //               kSecondaryMouseButton) {
                                        //             setState(() {
                                        //               cardA4 -=
                                        //                   currentValueOfChip;
                                        //               countFinalResult();
                                        //             });
                                        //           }
                                        //         },
                                        //         totalValue: cardA4,
                                        //         image:
                                        //             "assets/cardgame/mainpageimages/cards/4.png",
                                        //       ),
                                        //     ],
                                        //   ),
                                        // ),
                                        SizedBox(
                                          height: screenHeight * 0.115,
                                          child: Row(
                                            children: [
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardK5 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardK5 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardK5,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/5.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardK6 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardK6 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardK6,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/6.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardK7 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardK7 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardK7,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/7.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardK8 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardK8 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardK8,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/8.png",
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 15),
                                        SizedBox(
                                          height: screenHeight * 0.115,
                                          child: Row(
                                            children: [
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardQ9 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardQ9 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardQ9,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/9.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardQ10 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardQ10 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardQ10,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/10.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardQ11 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardQ11 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardQ11,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/11.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardQ12 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardQ12 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardQ12,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/12.png",
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(height: 15),
                                        SizedBox(
                                          height: screenHeight * 0.115,
                                          child: Row(
                                            children: [
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardJ13 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardJ13 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardJ13,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/13.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardJ14 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardJ14 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardJ14,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/14.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardJ15 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardJ15 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardJ15,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/15.png",
                                              ),
                                              cardsWidget(
                                                event: (
                                                  PointerDownEvent event,
                                                ) {
                                                  if (event.buttons ==
                                                      kPrimaryMouseButton) {
                                                    setState(() {
                                                      cardJ16 +=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  } else if (event.buttons ==
                                                      kSecondaryMouseButton) {
                                                    setState(() {
                                                      cardJ16 -=
                                                          currentValueOfChip;
                                                      countFinalResult();
                                                    });
                                                  }
                                                },
                                                totalValue: cardJ16,
                                                image:
                                                    "assets/cardgame/mainpageimages/cards/16.png",
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                        Container(
                          // margin: EdgeInsets.symmetric(
                          //     chorizontal: screenWidth * 0.01),
                          // color: Colors.yellow,
                          width: screenWidth * 0.345,
                          height: screenHeight * 0.31,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: screenHeight * 0.12,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(
                                            "assets/cardgame/mainpageimages/wincards/wincardsbg.png",
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      child: BlocBuilder<
                                        Card12timerCubit,
                                        Card12timerState
                                      >(
                                        builder: (context, timerState) {
                                          if (timerState
                                              is Card12timerStateUpdated) {
                                            if (int.parse(
                                                      timerState.seconds
                                                          .toString(),
                                                    ) >
                                                    4 &&
                                                int.parse(
                                                      timerState.seconds
                                                          .toString(),
                                                    ) <
                                                    294) {
                                              return BlocBuilder<
                                                Card12Last10dataCubit,
                                                Card12Last10dataCubitState
                                              >(
                                                builder: (
                                                  context,
                                                  winnerstate,
                                                ) {
                                                  if (winnerstate
                                                      is CCard12Last10dataCubitStateDataLoaded) {
                                                    if (int.parse(
                                                          timerState.seconds
                                                              .toString(),
                                                        ) ==
                                                        293) {
                                                      _isPopped = true;
                                                    }
                                                    var newData =
                                                        winnerstate.data;
                                                    var updateData =
                                                        newData["data"];
                                                    newUpdateData = updateData;

                                                    return ListView.builder(
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      itemCount:
                                                          updateData.length,
                                                      itemBuilder: (
                                                        context,
                                                        index,
                                                      ) {
                                                        return Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 4.0,
                                                              ), // Add spacing
                                                          child: Column(
                                                            children: [
                                                              SizedBox(
                                                                height: 3,
                                                              ),
                                                              Stack(
                                                                children: [
                                                                  Image.asset(
                                                                    "assets/card12/wincards/${updateData[index]["winner"]}.png",
                                                                    width:
                                                                        screenWidth *
                                                                        0.028,
                                                                  ),
                                                                  Positioned(
                                                                    top: -5,
                                                                    child: Text(
                                                                      "${updateData[index]["drawTime"]}",
                                                                      style: TextStyle(
                                                                        color:
                                                                            Colors.white,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              SizedBox(
                                                                height: 2,
                                                              ),
                                                              updateData[index]["xValue"] <
                                                                      2
                                                                  ? Container(
                                                                    width: 30,
                                                                    height: 20,
                                                                    color: Color(
                                                                      0xFFFFFFFF,
                                                                    ),
                                                                    child: Text(
                                                                      "N",
                                                                      style: TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color:
                                                                            Colors.red,
                                                                        fontSize:
                                                                            14,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                    ),
                                                                  )
                                                                  : Container(
                                                                    width: 30,
                                                                    height: 20,
                                                                    color: clr.Color(
                                                                      0xFFFFFFFF,
                                                                    ),
                                                                    child: Text(
                                                                      "${updateData[index]["xValue"]}X",
                                                                      style: TextStyle(
                                                                        fontWeight:
                                                                            FontWeight.bold,
                                                                        color:
                                                                            Colors.red,
                                                                        fontSize:
                                                                            14,
                                                                      ),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                    ),
                                                                  ),
                                                              SizedBox(
                                                                height: 1,
                                                              ),
                                                            ],
                                                          ),
                                                        );
                                                      },
                                                    );
                                                  }
                                                  return newUpdateData == null
                                                      ? Container()
                                                      : ListView.builder(
                                                        scrollDirection:
                                                            Axis.horizontal,
                                                        itemCount:
                                                            newUpdateData
                                                                .length,
                                                        itemBuilder: (
                                                          context,
                                                          index,
                                                        ) {
                                                          return Padding(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      4.0,
                                                                ), // Add spacing
                                                            child: Column(
                                                              children: [
                                                                SizedBox(
                                                                  height: 3,
                                                                ),
                                                                Image.asset(
                                                                  "assets/card12/wincards/${newUpdateData[index]["winner"]}.png",
                                                                  width:
                                                                      screenWidth *
                                                                      0.028,
                                                                ),
                                                                SizedBox(
                                                                  height: 2,
                                                                ),
                                                                newUpdateData[index]["xValue"] <
                                                                        2
                                                                    ? Container(
                                                                      width: 30,
                                                                      height:
                                                                          20,
                                                                      color: Color(
                                                                        0xFFFFFFFF,
                                                                      ),
                                                                      child: Text(
                                                                        "N",
                                                                        style: TextStyle(
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          color:
                                                                              Colors.red,
                                                                          fontSize:
                                                                              14,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                      ),
                                                                    )
                                                                    : Container(
                                                                      width: 30,
                                                                      height:
                                                                          20,
                                                                      color: Color(
                                                                        0xFFFFFFFF,
                                                                      ),
                                                                      child: Text(
                                                                        "${newUpdateData[index]["xValue"]}X",
                                                                        style: TextStyle(
                                                                          fontWeight:
                                                                              FontWeight.bold,
                                                                          color:
                                                                              Colors.red,
                                                                          fontSize:
                                                                              14,
                                                                        ),
                                                                        textAlign:
                                                                            TextAlign.center,
                                                                      ),
                                                                    ),
                                                                SizedBox(
                                                                  height: 1,
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                      );
                                                },
                                              );
                                            }
                                          }
                                          return newUpdateData == null
                                              ? Container()
                                              : ListView.builder(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                itemCount: newUpdateData.length,
                                                itemBuilder: (context, index) {
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 4.0,
                                                        ), // Add spacing
                                                    child: Column(
                                                      children: [
                                                        SizedBox(height: 3),
                                                        Image.asset(
                                                          "assets/card12/wincards/${newUpdateData[index]["winner"]}.png",
                                                          width:
                                                              screenWidth *
                                                              0.028,
                                                        ),
                                                        SizedBox(height: 2),
                                                        newUpdateData[index]["xValue"] <
                                                                2
                                                            ? Container(
                                                              width: 30,
                                                              height: 20,
                                                              color: Color(
                                                                0xFFFFFFFF,
                                                              ),
                                                              child: Text(
                                                                "N",
                                                                style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color:
                                                                      Colors
                                                                          .red,
                                                                  fontSize: 14,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            )
                                                            : Container(
                                                              width: 30,
                                                              height: 20,
                                                              color: Color(
                                                                0xFFFFFFFF,
                                                              ),
                                                              child: Text(
                                                                "${newUpdateData[index]["xValue"]}X",
                                                                style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .bold,
                                                                  color:
                                                                      Colors
                                                                          .red,
                                                                  fontSize: 14,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            ),
                                                        SizedBox(height: 1),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              );
                                        },
                                      ),
                                    ),
                                  ),

                                  // Expanded(
                                  //     child: Container(
                                  //         height: screenHeight * 0.12,
                                  //         decoration: BoxDecoration(
                                  //             image: DecorationImage(
                                  //                 image: AssetImage(
                                  //                     "assets/cardgame/mainpageimages/wincards/wincardsbg.png"))),
                                  //         child:
                                  //             BlocBuilder<AuthCubit, AuthState>(
                                  //                 builder:
                                  //                     (context, winnerstate) {
                                  //           if (winnerstate
                                  //               is Card12WinnerLoaded) {
                                  //             return Row(
                                  //               mainAxisAlignment:
                                  //                   MainAxisAlignment.spaceEvenly,
                                  //               children: [
                                  //                 Flexible(
                                  //                     child: Image.asset(
                                  //                         width:
                                  //                             screenWidth * 0.028,
                                  //                         "assets/cardgame/mainpageimages/wincards/a_ace.png")),
                                  //               ],
                                  //             );
                                  //           }
                                  //           return Container();
                                  //         }))),
                                ],
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: BlocBuilder<
                                      Card12timerCubit,
                                      Card12timerState
                                    >(
                                      builder: (context, timerState) {
                                        if (timerState
                                            is Card12timerStateUpdated) {
                                          if (timerState.seconds < 11) {
                                            clearAllData1();
                                            chipsSelectedIndex = 0;
                                          }
                                        }
                                        return Container(
                                          height: screenHeight * 0.11,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                "assets/cardgame/mainpageimages/chips/chipsbg.png",
                                              ),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              GestureDetector(
                                                onTap: () => selectChip(5),
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/5.png",
                                                    width:
                                                        chipsSelectedIndex == 5
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => selectChip(10),
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/10.png",
                                                    width:
                                                        chipsSelectedIndex == 10
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => selectChip(20),
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/20.png",
                                                    width:
                                                        chipsSelectedIndex == 20
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => selectChip(50), //
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/50.png",
                                                    width:
                                                        chipsSelectedIndex == 50
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => selectChip(100),
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/100.png",
                                                    width:
                                                        chipsSelectedIndex ==
                                                                100
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                              GestureDetector(
                                                onTap: () => selectChip(500),
                                                child: Container(
                                                  padding: EdgeInsets.all(5),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Image.asset(
                                                    "assets/cardgame/mainpageimages/chips/500.png",
                                                    width:
                                                        chipsSelectedIndex ==
                                                                500
                                                            ? screenWidth *
                                                                0.055
                                                            : screenWidth *
                                                                0.045,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () {
                                        clearAllData();
                                      },
                                      child: Card(
                                        elevation: 10,
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: screenWidth * 0.08,
                                          height: screenHeight * 0.058,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                "assets/card12/clear.png",
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          // child: Text(
                                          //   "CLEAR",
                                          //   textAlign: TextAlign.center,
                                          //   style: TextStyle(
                                          //     color: Colors.white,
                                          //     fontSize: isSmallScreen ? 15 : 20,
                                          //     fontWeight: FontWeight.bold,
                                          //   ),
                                          // ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () {
                                        // print("clicked on get data 10 card");
                                        context
                                            .read<AuthCubit>()
                                            .getLastCard1610Bets(
                                              context,
                                              width,
                                              height,
                                              3,
                                              "12 Card",
                                            );
                                      },
                                      child: Card(
                                        elevation: 10,
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: screenWidth * 0.08,
                                          height: screenHeight * 0.058,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                "assets/card12/reprint.png",
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          // child: Text(
                                          //   "REPRINT",
                                          //   textAlign: TextAlign.center,
                                          //   style: TextStyle(
                                          //     color: Colors.white,
                                          //     fontSize: isSmallScreen ? 15 : 20,
                                          //     fontWeight: FontWeight.bold,
                                          //   ),
                                          // ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () {
                                        String newSelectedDate = DateFormat(
                                          'yyyy-MM-dd',
                                        ).format(DateTime.now());

                                        context
                                            .read<Card12ViewResultCubit>()
                                            .initializecard12GetResultsSocket(
                                              newSelectedDate,
                                              3,
                                            );
                                        card12ResultDialog(context, 3);
                                      },
                                      child: Card(
                                        elevation: 10,
                                        child: Container(
                                          alignment: Alignment.center,
                                          width: screenWidth * 0.08,
                                          height: screenHeight * 0.058,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                "assets/card12/results.png",
                                              ),
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          // child: Text(
                                          //   "RESULTS",
                                          //   textAlign: TextAlign.center,
                                          //   style: TextStyle(
                                          //     color: Colors.white,
                                          //     fontSize: isSmallScreen ? 15 : 20,
                                          //     fontWeight: FontWeight.bold,
                                          //   ),
                                          // ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  BlocBuilder<
                                    BalanceUpdateCubit,
                                    BalanceUpdateState
                                  >(
                                    builder: (context, balancestate) {
                                      if (balancestate is BalanceLoaded) {
                                        // print(
                                        //   "Balance updated print button: ${balancestate.balance}",
                                        // );
                                        compareBalance = int.parse(
                                          balancestate.balance,
                                        );

                                        return GestureDetector(
                                          onTap: () {
                                            if (finalCardResult >
                                                compareBalance) {
                                              showLowBalanceDialog(context);
                                              // ScaffoldMessenger.of(
                                              //   context,
                                              // ).showSnackBar(
                                              //   SnackBar(
                                              //     content: Text(
                                              //       textAlign: TextAlign.center,
                                              //       "Low Balance!",
                                              //     ),
                                              //     duration: Duration(
                                              //       seconds: 2,
                                              //     ),
                                              //   ),
                                              // );

                                              clearAllData();
                                            } else if (finalCardResult > 0 &&
                                                finalCardResult <
                                                    compareBalance) {
                                              printCard12BetData();
                                            } else {}
                                          },
                                          child: Card(
                                            elevation: 10,
                                            child: Container(
                                              alignment: Alignment.center,
                                              width: screenWidth * 0.08,
                                              height: screenHeight * 0.058,
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                    "assets/card12/bet.png",
                                                  ),
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                              // child: Text(
                                              //   "BET",
                                              //   textAlign: TextAlign.center,
                                              //   style: TextStyle(
                                              //     color: Colors.white,
                                              //     fontSize:
                                              //         isSmallScreen ? 15 : 20,
                                              //     fontWeight: FontWeight.bold,
                                              //   ),
                                              // ),
                                            ),
                                          ),
                                        );
                                      } else {
                                        return Card(
                                          elevation: 10,
                                          child: Container(
                                            alignment: Alignment.center,
                                            width: screenWidth * 0.08,
                                            height: screenHeight * 0.058,
                                            decoration: BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  "assets/card12/bet.png",
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            // child: Text(
                                            //   "BET",
                                            //   textAlign: TextAlign.center,
                                            //   style: TextStyle(
                                            //     color: Colors.white,
                                            //     fontSize:
                                            //         isSmallScreen ? 15 : 20,
                                            //     fontWeight: FontWeight.bold,
                                            //   ),
                                            // ),
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  SizedBox(width: 1),

                                  ////////////////////////////////////////////////////////////////////////////////////////////////////
                                  // Flexible(
                                  //     child: GestureDetector(
                                  //   onTap: () {
                                  //     if (cardA1 > 0) {
                                  //       cardA1 += cardA1;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardA2 > 0) {
                                  //       cardA2 += cardA2;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardA3 > 0) {
                                  //       cardA3 += cardA3;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardA4 > 0) {
                                  //       cardA4 += cardA4;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardK5 > 0) {
                                  //       cardK5 += cardK5;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardK6 > 0) {
                                  //       cardK6 += cardK6;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardK7 > 0) {
                                  //       cardK7 += cardK7;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardK8 > 0) {
                                  //       cardK8 += cardK8;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardQ9 > 0) {
                                  //       cardQ9 += cardQ9;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardQ10 > 0) {
                                  //       cardQ10 += cardQ10;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardQ11 > 0) {
                                  //       cardQ11 += cardQ11;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardQ12 > 0) {
                                  //       cardQ12 += cardQ12;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardJ13 > 0) {
                                  //       cardJ13 += cardJ13;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardJ14 > 0) {
                                  //       cardJ14 += cardJ14;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardJ15 > 0) {
                                  //       cardJ15 += cardJ15;
                                  //       countFinalResult();
                                  //     }

                                  //     if (cardJ12 > 0) {
                                  //       cardJ12 += cardJ12;
                                  //       countFinalResult();
                                  //     }
                                  //   },
                                  //   child: Image.asset(
                                  //       width: screenWidth * 0.08,
                                  //       "assets/cardgame/mainpageimages/greenbuttons/double.png"),
                                  // )),
                                  // Flexible(
                                  //     child: Image.asset(
                                  //         width: screenWidth * 0.08,
                                  //         "assets/cardgame/mainpageimages/greenbuttons/rebet.png")),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                ///////////////////// third Column //////////////////////////////////////
                Flexible(
                  flex: 1,
                  child: Container(
                    // color: Colors.amber,
                    height: screenHeight,
                    width: screenWidth - (screenWidth * 0.4 * 2),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: EdgeInsets.all(screenWidth * 0.01),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Image.asset(
                                  "assets/cardgame/mainpageimages/cut.png",
                                  height: screenHeight * 0.04,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.03),
                        Container(
                          // margin: EdgeInsets.only(top: screenHeight * 0.05),
                          height: screenHeight * 0.1,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                "assets/cardgame/mainpageimages/bet template.png",
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: BlocBuilder<
                              Card12timerCubit,
                              Card12timerState
                            >(
                              builder: (context, state) {
                                if (state is Card12timerStateUpdated) {
                                  if (state.seconds < 11) {
                                    currentValueOfChip = 0;
                                    all_A = 0;
                                    cardA1 = 0;
                                    cardA2 = 0;
                                    cardA3 = 0;
                                    cardA4 = 0;
                                    clearAllData1();
                                  }
                                }
                                return Column(
                                  mainAxisSize:
                                      MainAxisSize
                                          .min, // Prevents unnecessary stretching
                                  children: [
                                    // GestureDetector(
                                    //   onTap: () {
                                    //     setState(() {
                                    //       all_A += currentValueOfChip;
                                    //       cardA1 += currentValueOfChip;
                                    //       cardA2 += currentValueOfChip;
                                    //       cardA3 += currentValueOfChip;
                                    //       cardA4 += currentValueOfChip;
                                    //       countFinalResult();
                                    //     });
                                    //   },
                                    //   child: Stack(
                                    //     alignment: Alignment.center,
                                    //     children: [
                                    //       SizedBox(
                                    //         height: 80, // Set desired height
                                    //         child: Image.asset(
                                    //           "assets/cardgame/mainpageimages/all aces.png",
                                    //           fit: BoxFit.contain,
                                    //         ),
                                    //       ),
                                    //       all_A <= 0
                                    //           ? Container()
                                    //           : Container(
                                    //             decoration: BoxDecoration(
                                    //               shape: BoxShape.circle,
                                    //               image: DecorationImage(
                                    //                 image: AssetImage(
                                    //                   "assets/cardgame/mainpageimages/chips/placedchip.png",
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //             width: 40,
                                    //             height: 40,
                                    //           ),
                                    //       Text(
                                    //         all_A <= 0 ? "" : "$all_A",
                                    //         style: TextStyle(
                                    //           fontSize: 10.sp,
                                    //           fontWeight: FontWeight.bold,
                                    //           color: Colors.green,
                                    //         ),
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
                                    SizedBox(height: 5),

                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          all_K += currentValueOfChip;
                                          cardK5 += currentValueOfChip;
                                          cardK6 += currentValueOfChip;
                                          cardK7 += currentValueOfChip;
                                          cardK8 += currentValueOfChip;
                                          countFinalResult();
                                        });
                                      },
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            height: 80,
                                            child: Image.asset(
                                              "assets/cardgame/mainpageimages/all kings.png",
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          all_K <= 0
                                              ? Container()
                                              : Container(
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  image: DecorationImage(
                                                    image: AssetImage(
                                                      "assets/cardgame/mainpageimages/chips/placedchip.png",
                                                    ),
                                                  ),
                                                ),
                                                width: 40,
                                                height: 40,
                                              ),
                                          Text(
                                            all_K <= 0 ? "" : "$all_K",
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 20),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          all_Q += currentValueOfChip;
                                          cardQ9 += currentValueOfChip;
                                          cardQ10 += currentValueOfChip;
                                          cardQ11 += currentValueOfChip;
                                          cardQ12 += currentValueOfChip;
                                          countFinalResult();
                                        });
                                      },
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            height: 80,
                                            child: Image.asset(
                                              "assets/cardgame/mainpageimages/all queens.png",
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          all_Q <= 0
                                              ? Container()
                                              : Container(
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  image: DecorationImage(
                                                    image: AssetImage(
                                                      "assets/cardgame/mainpageimages/chips/placedchip.png",
                                                    ),
                                                  ),
                                                ),
                                                width: 40,
                                                height: 40,
                                              ),
                                          Text(
                                            all_Q <= 0 ? "" : "$all_Q",
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(height: 20),

                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          all_J += currentValueOfChip;
                                          cardJ13 += currentValueOfChip;
                                          cardJ14 += currentValueOfChip;
                                          cardJ15 += currentValueOfChip;
                                          cardJ16 += currentValueOfChip;
                                          countFinalResult();
                                        });
                                      },
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          SizedBox(
                                            height: 80,
                                            child: Image.asset(
                                              "assets/cardgame/mainpageimages/all jacks.png",
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                          all_J <= 0
                                              ? Container()
                                              : Container(
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  image: DecorationImage(
                                                    image: AssetImage(
                                                      "assets/cardgame/mainpageimages/chips/placedchip.png",
                                                    ),
                                                  ),
                                                ),
                                                width: 40,
                                                height: 40,
                                              ),
                                          Text(
                                            all_J <= 0 ? "" : "$all_J",
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.green,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),

                        // SizedBox(height: screenHeight * 0.1),
                        Container(
                          width: screenWidth * 0.15,
                          height: screenHeight * 0.2,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/cardgame/mainpageimages/Timer.png",
                                width: screenWidth * 0.12,
                              ),
                              Image.asset(
                                "assets/cardgame/mainpageimages/Timer_3.png",
                                width: screenWidth * 0.09,
                              ),
                              BlocBuilder<Card12timerCubit, Card12timerState>(
                                builder: (context, timerState) {
                                  if (timerState is Card12timerStateUpdated) {
                                    double progress =
                                        timerState.seconds /
                                        180; // Assuming 180 seconds is the max time
                                    String timeText = _formatTimeSeconds(
                                      timerState.seconds,
                                    );

                                    return Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Transform.rotate(
                                          angle:
                                              -3.14 *
                                              2 *
                                              progress, // Rotate anticlockwise
                                          child: SizedBox(
                                            width: screenWidth * 0.09,
                                            height: screenWidth * 0.09,
                                            child: CircularProgressIndicator(
                                              value: progress,
                                              strokeWidth:
                                                  15, // Increased thickness
                                              valueColor:
                                                  AlwaysStoppedAnimation<Color>(
                                                    progress > 0.5
                                                        ? Colors.green
                                                        : progress > 0.2
                                                        ? Colors.orange
                                                        : Colors.red,
                                                  ),
                                              backgroundColor: Colors.grey[300],
                                            ),
                                          ),
                                        ),
                                        Text(
                                          timeText,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'DS-Digital',
                                          ),
                                        ),
                                      ],
                                    );
                                  } else {
                                    return Text("");
                                  }
                                },
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 30),
                        Container(
                          width: screenWidth * 0.12,
                          height: screenHeight * 0.05,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                "assets/cardgame/mainpageimages/barcode.png",
                              ),
                            ),
                          ),
                          child: Container(
                            width: screenWidth * 0.12,
                            height: screenHeight * 0.04,
                            // color: Colors.white,
                            child: TextFormField(
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "This field cannot be empty";
                                } else if (value.length != 6) {
                                  return "Must be exactly 6 digits";
                                } else if (!RegExp(
                                  r'^\d{8}$',
                                ).hasMatch(value)) {
                                  return "Only digits are allowed";
                                }
                                return null; // Input is valid
                              },
                              // maxLength: 6,
                              keyboardType: TextInputType.number,
                              controller: _barcodeController,
                              onFieldSubmitted: (value) {
                                // showSuccessDialog(context,
                                //     "Winning not declared ! \n Please wait..");
                                // showSuccessDialog(context, "Bettter Luck Next Time!");
                                context
                                    .read<BalanceUpdateCubit>()
                                    .initializeBalanceSocket();

                                context
                                    .read<Card12ClaimTicketCubit>()
                                    .initializecard12ClaimTicketSocket(
                                      context,
                                      _barcodeController.text,
                                      screenWidth,
                                      screenHeight,
                                      "card12",
                                      3,
                                    );

                                setState(() {
                                  _barcodeController.text = "";
                                });
                              },

                              cursorHeight: 12,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              decoration: InputDecoration(
                                counterText:
                                    "", // Hide default character counter
                                errorStyle: TextStyle(color: Colors.red),
                                hintText: 'Enter Ticket ID...',
                                hintStyle: TextStyle(
                                  fontSize: isSmallScreen ? 10 : 14,
                                ),
                                filled: true,
                                fillColor: Color(0xFFF5FCF9),
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 0,
                                  horizontal: 10,
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(1),
                                  ),
                                ),
                              ),
                              onSaved: (phone) {
                                // Save it
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: screenHeight * 0.01),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  cardsWidget({
    required PointerDownEventListener event,
    int totalValue = 0,
    required String image,
    String isText = "",
  }) {
    return Expanded(
      child: Listener(
        onPointerDown: event,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(image),
                Text(
                  "$isText",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            totalValue <= 0
                ? Container()
                : Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(
                        "assets/cardgame/mainpageimages/chips/placedchip.png",
                      ),
                    ),
                  ),
                  width: 50,
                  height: 50,
                ),
            Text(
              totalValue <= 0 ? "" : "$totalValue",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // void showLowBalanceDialog(BuildContext context, String message) {
  //   showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         content: Column(
  //           // Wrap content in a Column
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Text(message),
  //             RawKeyboardListener(
  //               // Add RawKeyboardListener
  //               focusNode: FocusNode(),
  //               onKey: (event) {
  //                 if (event is RawKeyDownEvent) {
  //                   if (event.logicalKey == LogicalKeyboardKey.enter ||
  //                       event.logicalKey == LogicalKeyboardKey.space) {
  //                     Navigator.pop(context);
  //                   }
  //                 }
  //               },
  //               child: const SizedBox.shrink(),
  //             ),
  //           ],
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () {
  //               Navigator.of(context).pop();
  //             },
  //             child: const Text("OK"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  //////////////////////////// place card12 bet //////////////
  ///
  Map<String, dynamic> card12BetData = {
    "bet1": 0,
    "bet2": 0,
    "bet3": 0,
    "bet4": 0,
    "bet5": 0,
    "bet6": 0,
    "bet7": 0,
    "bet8": 0,
    "bet9": 0,
    "bet10": 0,
    "bet11": 0,
    "bet12": 0,
    "advanceBet": false,
  };
  List<String> advanceArray = [];
  bool isAdvArray = false;
  void printCard12BetData() {
    final cubit = context.read<AuthCubit>();

    try {
      setState(() {
        card12BetData = {
          // "bet1": cardA1,
          // "bet2": cardA2,
          // "bet3": cardA3,
          // "bet4": cardA4,
          "bet1": cardK5,
          "bet2": cardK6,
          "bet3": cardK7,
          "bet4": cardK8,
          "bet5": cardQ9,
          "bet6": cardQ10,
          "bet7": cardQ11,
          "bet8": cardQ12,
          "bet9": cardJ13,
          "bet10": cardJ14,
          "bet11": cardJ15,
          "bet12": cardJ16,
          "advanceBet": false,
          "advanceArray": [],
          "gameId": 3,
        };
      });

      // print("============================print data===================");
      // print(card12BetData);
      cubit.emitConfirmBetCard12(card12BetData);
      // context.read<BalanceUpdateCubit>().initializeBalanceSocket();
      clearAllData();
    } catch (e) {
      print("error card12 bet place $e");
    }
  }

  //////////////////// show account pop up /////////////////////

  /////////////// Show Account For Account ////////////////
  void showAccountPopup(
    BuildContext context,
    double screenWidth,
    double screenHeight,
  ) {
    String username = '';
    String playPoint = '';
    String winAmount = '';
    String commission = '';
    String nettopay = '';

    DateTime now = DateTime.now();
    String serverTime = DateFormat('yyyy-MM-dd hh:mm a').format(now);
    DateTime? _fromDate;
    DateTime? _toDate;
    String fromDate = 'yyyy-mm-dd';
    String toDate = 'yyyy-mm-dd';

    Future<void> _selectDateRange() async {
      DateTime now = DateTime.now();
      DateTime firstDate = DateTime(
        now.year - 5,
      ); // Allows selecting past dates
      DateTime lastDate = DateTime(
        now.year + 5,
      ); // Allows selecting future dates

      final DateTimeRange? picked = await showDateRangePicker(
        context: context,
        firstDate: firstDate,
        lastDate: lastDate,
        initialDateRange:
            _fromDate != null && _toDate != null
                ? DateTimeRange(start: _fromDate!, end: _toDate!)
                : null,
        builder: (context, child) {
          return Center(
            child: Container(
              width:
                  MediaQuery.of(context).size.width * 0.3, // Adjust the width
              height:
                  MediaQuery.of(context).size.height * 0.5, // Adjust the height
              child: Theme(
                data: ThemeData.light().copyWith(
                  dialogTheme: DialogThemeData(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                child: child!,
              ),
            ),
          );
        },
      );

      if (picked != null) {
        setState(() {
          _fromDate = picked.start;
          _toDate = picked.end;

          fromDate = "${_fromDate!.toLocal()}".split(' ')[0];
          toDate = "${_toDate!.toLocal()}".split(' ')[0];

          context
              .read<Card12CountersaleNettopayCubit>()
              .initializecard12CounterSaleNettoPaySocket(fromDate, toDate, 2);
        });
      }
    }

    String _displayText() {
      if (_fromDate == null || _toDate == null) {
        return "yyyy-mm-dd";
      }
      return "${_fromDate!.toLocal()}".split(' ')[0] +
          " to " +
          "${_toDate!.toLocal()}".split(' ')[0];
    }

    bool is_counter_sale = true;
    bool is_net_to_pay = false;
    // bool btnSelected = true;
    Color btnSelectedColor = Color(0xFF5499c7);
    Color btnUnselectedColor = Color.fromARGB(255, 235, 239, 241);

    // ignore: non_constant_identifier_names
    countersale_netto_pay({
      VoidCallback? onClick,
      required String title,
      double? fontsize,
      Color? bgColor,
      double? borderRadius,
    }) {
      return ElevatedButton(
        onPressed: onClick,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(borderRadius!)),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(fontSize: fontsize, color: Colors.white),
        ),
      );
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              insetPadding: EdgeInsets.zero,
              child: Container(
                width: screenWidth * 0.9,
                height: screenHeight * 0.9,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/bg.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [
                    // Header row with title and close button
                    Container(
                      width: screenWidth * 0.9,
                      height: screenHeight * 0.05,
                      color: Color(0xFFFFFFFF),
                      child: Row(
                        children: [
                          SizedBox(width: 60, height: 60),
                          Spacer(),
                          Text(
                            "Account",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Spacer(),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context); // Close the dialog
                            },
                            child: Image.asset(
                              "assets/duskadam/closewindow.png",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    Row(
                      children: [
                        SizedBox(width: 15),
                        countersale_netto_pay(
                          onClick: () {
                            setDialogState(() {
                              is_counter_sale = true;
                              is_net_to_pay = false;
                            });
                          },
                          title: "Counter Sale",
                          fontsize: 12.sp,
                          bgColor: Color(0xFF00b700),
                          borderRadius: 2,
                        ),
                        SizedBox(width: 5),
                        countersale_netto_pay(
                          onClick: () {
                            setDialogState(() {
                              is_counter_sale = false;
                              is_net_to_pay = true;
                            });
                          },
                          title: "Net Tot Pay",
                          fontsize: 12.sp,
                          bgColor: Color(0xFF00b700),
                          borderRadius: 2,
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.04),

                    Row(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(width: 15),
                        Text(
                          "   ",
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 5),
                        GestureDetector(
                          onTap: _selectDateRange,
                          child: Container(
                            padding: EdgeInsets.only(
                              top: 5,
                              right: 65,
                              bottom: 5,
                              left: 5,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Color(0xFF00b700),
                                width: 0.2,
                              ),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "         Select Date",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        countersale_netto_pay(
                          onClick: () {
                            context
                                .read<Card12CountersaleNettopayCubit>()
                                .initializecard12CounterSaleNettoPaySocket(
                                  fromDate,
                                  toDate,
                                  2,
                                );
                          },
                          title: "Submit",
                          fontsize: 12.sp,
                          bgColor: Color(0xFF00b700),
                          borderRadius: 2,
                        ),
                        SizedBox(width: 5),
                        countersale_netto_pay(
                          onClick: () {
                            String currentDate = DateFormat(
                              'yyyy-MM-dd',
                            ).format(DateTime.now());

                            context
                                .read<Card12CountersaleNettopayCubit>()
                                .initializecard12CounterSaleNettoPaySocket(
                                  currentDate,
                                  currentDate,
                                  2,
                                );
                          },
                          title: "Cancel",
                          fontsize: 12.sp,
                          bgColor: Color(0xFF00b700),
                          borderRadius: 2,
                        ),
                        SizedBox(width: 5),
                        countersale_netto_pay(
                          onClick: () {
                            if (is_net_to_pay) {
                              CArd12NetToPayPrint.netToPayPrintReceipt(
                                username,
                                fromDate,
                                toDate,
                                playPoint,
                                winAmount,
                                commission,
                                nettopay,
                                serverTime,
                                "12 Card",
                              );
                            } else {
                              card12CounterSalePrintReceipt(
                                username,
                                fromDate,
                                toDate,
                                playPoint,
                                winAmount,
                                commission,
                                nettopay,
                                serverTime,
                                "12 Card",
                              );
                            }
                          },
                          title: "Print",
                          fontsize: 12.sp,
                          bgColor: Color(0xFF00b700),
                          borderRadius: 2,
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.04),

                    BlocBuilder<
                      Card12CountersaleNettopayCubit,
                      Card12CountersalenettopayState
                    >(
                      builder: (context, state) {
                        if (state is CCard12CountersalenettopayStateUpdated) {
                          var data = state.data;
                          var totalUserBets = state.data[0]['totalUserBets'];

                          int listLength = totalUserBets.length;

                          username = data[0]["username"];
                          playPoint = data[0]["playPoint"].toString();
                          winAmount = data[0]["totalWinAmount"].toString();
                          commission = data[0]["commission"].toString();
                          nettopay = data[0]["netToPay"].toString();

                          if (totalUserBets.length == 1) {
                            fromDate = totalUserBets[0]["date"];
                            toDate = totalUserBets[0]["date"];
                          } else {
                            var totalUserBets =
                                data[0]['totalUserBets'] as List<dynamic>;

                            if (totalUserBets.isNotEmpty) {
                              // Extract dates and convert them to String
                              List<String> dates =
                                  totalUserBets
                                      .map((bet) => bet['date'].toString())
                                      .toList();

                              // Sort dates
                              dates.sort((a, b) => a.compareTo(b));

                              fromDate = dates.first; // Earliest date
                              toDate = dates.last; // Latest date
                            }
                          }

                          return Row(
                            children: [
                              SizedBox(width: 5),
                              card12AccountTable(),
                              SizedBox(width: 10),
                              Expanded(
                                child: Container(
                                  padding: EdgeInsets.only(left: 10),
                                  height: screenHeight * 0.6,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.white),
                                    borderRadius: BorderRadius.circular(1),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 10),
                                      Text(
                                        "Game Id : 12 Card",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Counter Sale",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Retailer Code : $username",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "$fromDate To $toDate",
                                        style: TextStyle(
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Divider(
                                        height: 2,
                                        color: Colors.white,
                                        thickness: 5,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Play                 ${data[0]["playPoint"].toString()}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Win                 ${data[0]["totalWinAmount"].toString()}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      is_net_to_pay
                                          ? SizedBox(height: 10)
                                          : Container(),
                                      is_net_to_pay
                                          ? Text(
                                            "Commission    ${data[0]["commission"].toString()}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFFFFFFFF),
                                            ),
                                          )
                                          : Container(),
                                      SizedBox(height: 10),
                                      Divider(
                                        height: 2,
                                        color: Colors.white,
                                        thickness: 5,
                                      ),
                                      SizedBox(height: 10),
                                      is_net_to_pay
                                          ? Text(
                                            "Outstanding   ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString()) - double.parse(data[0]["commission"].toString())).toString()}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFFFFFFFF),
                                            ),
                                          )
                                          : Text(
                                            "Outstanding   ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString())).toString()}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFFFFFFFF),
                                            ),
                                          ),
                                      SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 5),
                            ],
                          );
                        }
                        return Container();
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}


//////////////////// wheel triggering code ///////////////////
    // Wrap(
    //           spacing: 8,
    //           runSpacing: 8,
    //           children: List.generate(12, (index) {
    //             return ElevatedButton(
    //               onPressed: () => _changeStateMachine(index + 1),
    //               style: ElevatedButton.styleFrom(
    //                 backgroundColor:
    //                     currentState == index + 1 ? Colors.blue : Colors.grey,
    //               ),
    //               child: Text('${index + 1}'),
    //             );
    //           }),
    //         ),


