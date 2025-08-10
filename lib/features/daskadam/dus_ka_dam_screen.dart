import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:diamond/features/card16/card16game/playsound/sound_manager.dart';
import 'package:diamond/features/daskadam/constant/current_image_index.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/claimticket/claim_ticket_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/counter_sale_nettotpay_cubit/countersale_nettotpay_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/counter_sale_nettotpay_cubit/countersale_nettotpay_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/dkdWinner/dkd_winner_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/dkdWinner/dkd_winner_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_cubit1.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_state.dart';
import 'package:diamond/features/daskadam/print_receipt_code/counter_sale_print.dart';
import 'package:diamond/features/daskadam/print_receipt_code/net_to_pay_print.dart';
import 'package:diamond/features/daskadam/widgets/dkd_account_table.dart';
import 'package:diamond/features/daskadam/widgets/dkdcancel_dialog.dart';
import 'package:diamond/features/daskadam/widgets/viewdkd_result.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_state.dart';
import 'package:diamond/features/utils/cubit/globtimercubit/timer_cubit.dart';
import 'package:diamond/features/utils/forallpopup/onclickmenupopup/low_balance_popup.dart';
import 'package:diamond/features/utils/screens/splash_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:sizer/sizer.dart';

class DusKaDamScreen extends StatefulWidget {
  const DusKaDamScreen({super.key});

  @override
  State<DusKaDamScreen> createState() => _DusKaDamScreenState();
}

class _DusKaDamScreenState extends State<DusKaDamScreen>
    with SingleTickerProviderStateMixin {
  // List of asset images
  bool isChecked1 = false;
  bool isChecked2 = false;
  bool isChecked3 = false;
  bool isChecked4 = false;

  bool is1234Checked = false;
  bool is5678Checked = false;
  bool is9101112Checked = false;

  bool isLowNumberChecked = false;
  bool isHighNumberChecked = false;

  bool isEvenChecked = false;
  bool isOddChecked = false;

  int compareBalance = 0;
  final List<String> _images = [
    'assets/duskadam/colored/Asset 1.png',
    'assets/duskadam/colored/Asset 2.png',
    'assets/duskadam/colored/Asset 3.png',
    'assets/duskadam/colored/Asset 4.png',
    'assets/duskadam/colored/Asset 5.png',
    'assets/duskadam/colored/Asset 6.png',
    'assets/duskadam/colored/Asset 7.png',
    'assets/duskadam/colored/Asset 8.png',
    'assets/duskadam/colored/Asset 9.png',
    'assets/duskadam/colored/Asset 10.png',
    'assets/duskadam/colored/Asset 11.png',
    'assets/duskadam/colored/Asset 12.png',
  ];

  final List<String> _imagesRight = [
    'assets/duskadam/N.png',
    'assets/duskadam/2x.png',
    'assets/duskadam/3x.png',
    'assets/duskadam/4x.png',
    'assets/duskadam/5x.png',
    'assets/duskadam/6x.png',
    'assets/duskadam/7x.png',
    'assets/duskadam/8x.png',
    'assets/duskadam/9x.png',
    'assets/duskadam/10x.png',
    'assets/duskadam/11x.png',
    'assets/duskadam/12x.png',
  ];

  late AnimationController _controller;
  late Animation<double> _animation;
  late int _currentImageIndex;
  late int _currentImageIndexRight;

  bool _isAnimating = false;

  void getTodaysResultListByDate() {
    String newSelectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    context.read<GetAndViewResultCubit>().initializeGetResultsSocket(
      newSelectedDate,
      1,
    );
  }

  @override
  void initState() {
    super.initState();
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    context.read<DasKaDamDrawTimeCubit>().initializeDrawTimeSocket();
    getTodaysResultListByDate();

    _currentImageIndex = 0;
    _currentImageIndexRight = 0;

    // AnimationController for changing images
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5), // Adjust duration as needed
    )..addListener(() {
      setState(() {
        _currentImageIndex = (_currentImageIndex + 1) % _images.length;
        _currentImageIndexRight =
            (_currentImageIndexRight + 1) % _imagesRight.length;
      });
    });

    // Ensure animation stops at the correct image
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _isAnimating = false;
          getTodaysResultListByDate();
          context.read<DasKaDamDrawTimeCubit>().initializeDrawTimeSocket();
        });
      }
    });
  }

  void _startAnimation(String winner, String xValue) {
    _controller.reset();
    _isAnimating = true;

    _controller.forward().then((_) {
      // Ensure final image is set correctly when animation stops
      setState(() {
        _currentImageIndex = int.parse(winner) - 1;
        _currentImageIndexRight = int.parse(xValue) - 1;
      });
    });
  }

  // Update the image index based on animation value
  void _updateImage() {
    setState(() {
      _currentImageIndex = (_currentImageIndex + 1) % _images.length;
      _currentImageIndexRight =
          (_currentImageIndexRight + 1) % _imagesRight.length;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    // _timer.cancel();
    super.dispose();
  }

  /////////////////////////////////////////////////////////////////////////////
  final TextEditingController _barcodeController = TextEditingController();

  int downRowSelectedIndex = 0;
  int upRowSelectedIndex = 0;
  List<int> coinTotals = List<int>.filled(12, 0);
  int placeTotalCoin1 = 0;
  int placeTotalCoin2 = 0;
  int placeTotalCoin3 = 0;
  int placeTotalCoin4 = 0;
  int placeTotalCoin5 = 0;
  int placeTotalCoin6 = 0;
  int placeTotalCoin7 = 0;
  int placeTotalCoin8 = 0;
  int placeTotalCoin9 = 0;
  int placeTotalCoin10 = 0;
  int placeTotalCoin11 = 0;
  int placeTotalCoin12 = 0;

  int finalResult = 0;
  countFinalResult() {
    try {
      setState(() {
        finalResult =
            placeTotalCoin1 +
            placeTotalCoin2 +
            placeTotalCoin3 +
            placeTotalCoin4 +
            placeTotalCoin5 +
            placeTotalCoin6 +
            placeTotalCoin7 +
            placeTotalCoin8 +
            placeTotalCoin9 +
            placeTotalCoin10 +
            placeTotalCoin11 +
            placeTotalCoin12;
        if (advanceArray.isNotEmpty) {
          finalResult = finalResult * advanceArray.length;
        }
        if (finalResult < 0) {
          setState(() {
            finalResult = 0;
          });
        }
      });
    } catch (e) {
      print("Error in countFinalResult()");
    }
  }

  Map<String, dynamic> betData = {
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
  void printBetData(bool isAdvanceBet, List<String> arr) {
    final cubit = context.read<AuthCubit>();

    setState(() {
      betData = {
        "bet1": placeTotalCoin1,
        "bet2": placeTotalCoin2,
        "bet3": placeTotalCoin3,
        "bet4": placeTotalCoin4,
        "bet5": placeTotalCoin5,
        "bet6": placeTotalCoin6,
        "bet7": placeTotalCoin7,
        "bet8": placeTotalCoin8,
        "bet9": placeTotalCoin9,
        "bet10": placeTotalCoin10,
        "bet11": placeTotalCoin11,
        "bet12": placeTotalCoin12,
        "advanceBet": isAdvanceBet,
        "advanceArray": arr,
        "gameId": 1,
      };
    });

    cubit.emitConfirmBet(betData);
    // context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    resetAllData1();
  }

  resetAllData1() {
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    setState(() {
      finalResult = 0;
      upRowSelectedIndex = 0;
      advanceArray.clear();
      advanceArray = [];
      isAdvArray = false;

      isChecked1 = false;
      isChecked2 = false;
      isChecked3 = false;
      isChecked4 = false;
      isLowNumberChecked = false;
      isHighNumberChecked = false;

      isEvenChecked = false;
      isOddChecked = false;

      is1234Checked = false;
      is5678Checked = false;
      is9101112Checked = false;

      placeTotalCoin1 = 0;
      placeTotalCoin2 = 0;
      placeTotalCoin3 = 0;
      placeTotalCoin4 = 0;
      placeTotalCoin5 = 0;
      placeTotalCoin6 = 0;
      placeTotalCoin7 = 0;
      placeTotalCoin8 = 0;
      placeTotalCoin9 = 0;
      placeTotalCoin10 = 0;
      placeTotalCoin11 = 0;
      placeTotalCoin12 = 0;
    });
  }

  resetAllData() {
    // context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    finalResult = 0;
    upRowSelectedIndex = 0;
    advanceArray.clear();
    advanceArray = [];
    isAdvArray = false;

    isChecked1 = false;
    isChecked2 = false;
    isChecked3 = false;
    isChecked4 = false;
    isLowNumberChecked = false;
    isHighNumberChecked = false;

    isEvenChecked = false;
    isOddChecked = false;

    is1234Checked = false;
    is5678Checked = false;
    is9101112Checked = false;

    placeTotalCoin1 = 0;
    placeTotalCoin2 = 0;
    placeTotalCoin3 = 0;
    placeTotalCoin4 = 0;
    placeTotalCoin5 = 0;
    placeTotalCoin6 = 0;
    placeTotalCoin7 = 0;
    placeTotalCoin8 = 0;
    placeTotalCoin9 = 0;
    placeTotalCoin10 = 0;
    placeTotalCoin11 = 0;
    placeTotalCoin12 = 0;
  }

  bool is_counter_sale = true;
  bool is_net_to_pay = false;
  // bool btnSelected = true;
  Color btnSelectedColor = Color(0xFF00b700);
  Color btnUnselectedColor = Color(0xFF00b700);

  //////////////////////////////////// Timer //////////////////////////////
  late Timer _timer;
  int _seconds = 150; // 2 minutes and 30 seconds

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          _timer.cancel();
        }
      });
    });
  }

  String _formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return "${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}";
  }

  //////////////////////////////////////////////////////////////////////////

  void placeBet(int downIndexValue, String whichClick) {
    if (downIndexValue == 10 && whichClick == 'left') {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 20) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 50) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 100) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 500) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 1000) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    }

    if (downIndexValue == 10 && whichClick == 'left') {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 20) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 50) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 100) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 500) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    } else if (downIndexValue == 1000) {
      placeTotalCoin10 = placeTotalCoin10 + downIndexValue;
    }
  }

  void onDialogClosed(BuildContext context) {
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
  }

  String _formatTimeSeconds(int seconds) {
    final int minutes = seconds ~/ 60;
    final int remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool is1024x768 = screenWidth <= 1024 && screenHeight >= 768;
    bool is2688x1664 = screenWidth <= 2688 && screenHeight >= 1664;
    return Scaffold(
      body: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Row(
          children: [
            Flexible(
              flex: 1,
              child: Stack(
                children: [
                  Container(
                    width: screenWidth,
                    height: screenHeight,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/duskadam/01.jpg"),
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    top: screenHeight * 0.009,
                    child: SizedBox(
                      width: screenWidth,
                      child: Row(
                        children: [
                          SizedBox(width: screenWidth * 0.02),
                          BlocBuilder<BalanceUpdateCubit, BalanceUpdateState>(
                            builder: (context, state) {
                              return Text(
                                state is BalanceLoaded
                                    ? "Balance: ${state.balance}"
                                    : "Balance: loading...",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            },
                          ),
                          SizedBox(width: screenWidth * 0.14),
                          Text(
                            "ID - $globalusername",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: screenWidth * 0.1),

                          BlocBuilder<DasKaDamTimerCubit, DasKaDamTimerState>(
                            builder: (context, timerState) {
                              if (timerState is DasKaDamTimerUpdated) {
                                if (timerState.seconds < 10) {
                                  return Expanded(
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/duskadam/question.png",
                                          width: screenWidth * 0.04,
                                        ),
                                        SizedBox(width: 2),
                                        GestureDetector(
                                          onTap: () {},
                                          child: Image.asset(
                                            "assets/duskadam/page.png",
                                            width: screenWidth * 0.04,
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        GestureDetector(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Image.asset(
                                            "assets/duskadam/cross.png",
                                            width: screenWidth * 0.04,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }
                              }
                              return Expanded(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      "assets/duskadam/question.png",
                                      width: screenWidth * 0.04,
                                    ),
                                    SizedBox(width: 2),
                                    GestureDetector(
                                      onTap: () {
                                        String currentDate = DateFormat(
                                          'yyyy-MM-dd',
                                        ).format(DateTime.now());

                                        context
                                            .read<CountersaleNettotpayCubit>()
                                            .initializeCounterSaleNettoPaySocket(
                                              currentDate,
                                              currentDate,
                                              1,
                                            );

                                        showAccountPopup(
                                          context,
                                          screenWidth,
                                          screenHeight,
                                        );
                                      },
                                      child: Image.asset(
                                        "assets/duskadam/page.png",
                                        width: screenWidth * 0.04,
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: Image.asset(
                                        "assets/duskadam/cross.png",
                                        width: screenWidth * 0.04,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          BlocBuilder<DasKaDamTimerCubit, DasKaDamTimerState>(
                            builder: (context, timerState) {
                              if (timerState is DasKaDamTimerUpdated) {
                                if (timerState.seconds < 10) {
                                  return Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/duskadam/print.png",
                                          width: screenWidth * 0.04,
                                        ),
                                      ),
                                      SizedBox(width: screenWidth * 0.01),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/duskadam/cancel.png",
                                          width: screenWidth * 0.04,
                                        ),
                                      ),
                                      SizedBox(width: screenWidth * 0.01),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/duskadam/pati.png",
                                          width: screenWidth * 0.04,
                                        ),
                                      ),
                                      SizedBox(width: screenWidth * 0.01),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/duskadam/advance.png",
                                          width: screenWidth * 0.04,
                                        ),
                                      ),
                                      SizedBox(width: screenWidth * 0.01),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/duskadam/lock.png",
                                          width: screenWidth * 0.04,
                                        ),
                                      ),
                                      SizedBox(width: screenWidth * 0.005),
                                    ],
                                  );
                                }
                              }
                              return Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      // reprintDialog(context, screenWidth, screenHeight);
                                      context
                                          .read<AuthCubit>()
                                          .getLastDKD10Bets(
                                            context,
                                            screenWidth,
                                            screenHeight,
                                            1,
                                            "10 Ka Dam",
                                            "REPRINT",
                                          );
                                    },
                                    child: Image.asset(
                                      "assets/duskadam/print.png",
                                      width: screenWidth * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.01),
                                  GestureDetector(
                                    onTap: () {
                                      context
                                          .read<AuthCubit>()
                                          .getCurrentDrawTickets(1);

                                      dkdcancelDialog(
                                        context,
                                        screenWidth,
                                        screenHeight,
                                        onDialogClosed, //
                                      );
                                    },
                                    child: Image.asset(
                                      "assets/duskadam/cancel.png",
                                      width: screenWidth * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.01),
                                  GestureDetector(
                                    onTap: () {
                                      String newSelectedDate = DateFormat(
                                        'yyyy-MM-dd',
                                      ).format(DateTime.now());

                                      context
                                          .read<GetAndViewResultCubit>()
                                          .initializeGetResultsSocket(
                                            newSelectedDate,
                                            1,
                                          );
                                      showResultDialog(context, 1);
                                    },
                                    child: Image.asset(
                                      "assets/duskadam/pati.png",
                                      width: screenWidth * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.01),
                                  GestureDetector(
                                    onTap: () {
                                      // advanceDrawDialog(
                                      //     context,
                                      //     MediaQuery.of(context).size.width,
                                      //     MediaQuery.of(context).size.height,
                                      //     (selectedSlots) {
                                      //   setState(() {
                                      //     if (selectedSlots.isNotEmpty) {
                                      //       isAdvArray = true;
                                      //       advanceArray = selectedSlots;
                                      //       print(
                                      //           "printing advance array in advanceDrawDialog");

                                      //       print(advanceArray);
                                      //     } else {
                                      //       isAdvArray = false;
                                      //     }
                                      //   });
                                      // }, (selectDrawSlots) {
                                      //   print("selected numbered draw slots");
                                      //   if (selectDrawSlots.isNotEmpty) {
                                      //     isAdvArray = true;
                                      //     advanceArray = selectDrawSlots;
                                      //     print(
                                      //         "printing advance array in advanceDraw select Dialog");

                                      //     print(advanceArray);
                                      //   } else {
                                      //     isAdvArray = false;
                                      //   }
                                      // });
                                    },
                                    child: Image.asset(
                                      "assets/duskadam/advance.png",
                                      width: screenWidth * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.01),
                                  GestureDetector(
                                    onTap: () {
                                      // showChangePasswordDialog(
                                      //     context, screenWidth, screenHeight);
                                    },
                                    child: Image.asset(
                                      "assets/duskadam/lock.png",
                                      width: screenWidth * 0.04,
                                    ),
                                  ),
                                  SizedBox(width: screenWidth * 0.005),
                                ],
                              );
                            },
                          ),
                          SizedBox(width: screenWidth * 0.02),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: screenHeight * 0.08,
                    left: screenWidth * 0.23,
                    child: SizedBox(
                      width: screenWidth * 0.18,
                      height: screenHeight * 0.06,
                      // color: Colors.green,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            "Draw",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 19.sp,
                            ),
                          ),
                          SizedBox(width: 15),
                          BlocBuilder<
                            DasKaDamDrawTimeCubit,
                            DasKaDamDrawTimeState
                          >(
                            builder: (context, state) {
                              if (state is DasKaDamDrawTimeLoaded) {
                                return Text(
                                  state.drawTime, // Display time from state
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                  ),
                                );
                              }
                              return Text(
                                "Loading...",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    top: screenHeight * 0.09,
                    right: screenWidth * 0.52,
                    child: BlocBuilder<DasKaDamTimerCubit, DasKaDamTimerState>(
                      builder: (context, state) {
                        String timeText = _formatTimeSeconds(
                          _seconds,
                        ); // Default time

                        if (state is DasKaDamTimerUpdated) {
                          // Update the timer text with the new seconds value from the socket event
                          timeText = _formatTimeSeconds(state.seconds);
                        }

                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            // Image.asset(
                            //   width: screenWidth * 0.26,
                            //   height: screenHeight * 0.24,
                            //   'assets/duskadam/timer.png',
                            //   fit: BoxFit.contain,
                            // ),
                            Text(
                              timeText,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.yellow,
                                shadows: [
                                  Shadow(
                                    offset: Offset(2, 2),
                                    blurRadius: 4,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  // Positioned(
                  //   top: screenHeight * 0.08,
                  //   right: screenWidth * 0.49,
                  //   child: BlocBuilder<TimerCubit, TimerState>(
                  //     builder: (context, state) {
                  //       String timeText =
                  //           _formatTimeSeconds(_seconds); // Default time

                  //       if (state is TimerUpdated) {
                  //         // Update the timer text with the new seconds value from the socket event
                  //         timeText = _formatTimeSeconds(state.seconds);
                  //       }

                  //       return Stack(
                  //         alignment: Alignment.center,
                  //         children: [
                  //           Text(
                  //             timeText,
                  //             style: TextStyle(
                  //               fontSize: 18.sp,
                  //               fontWeight: FontWeight.bold,
                  //               color: Colors.yellow,
                  //               shadows: [
                  //                 Shadow(
                  //                   offset: Offset(2, 2),
                  //                   blurRadius: 4,
                  //                   color: Colors.black,
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //         ],
                  //       );
                  //     },
                  //   ),
                  // ),
                  ///////////////////////////////////// 3N //////////////////
                  Positioned(
                    top: is1024x768 ? screenHeight * 0.37 : screenHeight * 0.44,
                    right: is1024x768 ? screenWidth * 0.35 : screenWidth * 0.37,
                    child: BlocListener<DkdWinnerCubit, DkdWinnerState>(
                      listener: (context, state) {
                        if (state is DKDWinnerUpdated) {
                          // context
                          //     .read<DrawTimeCubit>()
                          //     .initializeDrawTimeSocket();
                          _startAnimation(state.winner, state.xvalue);
                        }
                      },
                      child: Container(),
                      // child: BlocBuilder<DkdWinnerCubit, DkdWinnerState>(
                      //   builder: (context, state) {
                      //     if (state is DKDWinnerUpdated) {
                      //       return is1024x768
                      //           ? SizedBox(
                      //               width:
                      //                   MediaQuery.of(context).size.width * 0.16,
                      //               height:
                      //                   MediaQuery.of(context).size.height * 0.18,
                      //               child: Row(
                      //                 children: [
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       _images[
                      //                           _currentImageIndex], // Updated to reflect animation or final image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       _imagesRight[
                      //                           _currentImageIndexRight], // Updated for right-side image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             )
                      //           : SizedBox(
                      //               width:
                      //                   MediaQuery.of(context).size.width * 0.11,
                      //               height:
                      //                   MediaQuery.of(context).size.height * 0.13,
                      //               child: Row(
                      //                 children: [
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       _images[
                      //                           _currentImageIndex], // Updated to reflect animation or final image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       _imagesRight[
                      //                           _currentImageIndexRight], // Updated for right-side image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             );
                      //     } else {
                      //       return is1024x768
                      //           ? SizedBox(
                      //               width:
                      //                   MediaQuery.of(context).size.width * 0.16,
                      //               height:
                      //                   MediaQuery.of(context).size.height * 0.18,
                      //               child: Row(
                      //                 children: [
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                   Flexible(
                      //                     child: Image.asset(
                      //                       "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                      //                       fit: BoxFit.cover,
                      //                     ),
                      //                   ),
                      //                 ],
                      //               ),
                      //             )
                      //           : SizedBox();
                      //     }
                      //   },
                      // ),
                    ),
                  ),
                  // Positioned(
                  //   top: is1024x768 ? screenHeight * 0.37 : screenHeight * 0.42,
                  //   right: is1024x768 ? screenWidth * 0.35 : screenWidth * 0.35,
                  //   child: BlocListener<DkdWinnerCubit, DkdWinnerState>(
                  //     listener: (context, state) {
                  //       if (state is DKDWinnerUpdated) {
                  //         // context
                  //         //     .read<DrawTimeCubit>()
                  //         //     .initializeDrawTimeSocket();
                  //         _startAnimation(state.winner, state.xvalue);
                  //       }
                  //     },
                  //     child: BlocBuilder<DkdWinnerCubit, DkdWinnerState>(
                  //       builder: (context, state) {
                  //         if (state is DKDWinnerUpdated) {
                  //           return is1024x768
                  //               ? SizedBox(
                  //                   width:
                  //                       MediaQuery.of(context).size.width * 0.16,
                  //                   height:
                  //                       MediaQuery.of(context).size.height * 0.18,
                  //                   child: Row(
                  //                     children: [
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           _images[
                  //                               _currentImageIndex], // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           _imagesRight[
                  //                               _currentImageIndexRight], // Updated for right-side image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 )
                  //               : SizedBox(
                  //                   width:
                  //                       MediaQuery.of(context).size.width * 0.13,
                  //                   height:
                  //                       MediaQuery.of(context).size.height * 0.15,
                  //                   child: Row(
                  //                     children: [
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           _images[
                  //                               _currentImageIndex], // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           _imagesRight[
                  //                               _currentImageIndexRight], // Updated for right-side image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 );
                  //         } else {
                  //           return is1024x768
                  //               ? SizedBox(
                  //                   width:
                  //                       MediaQuery.of(context).size.width * 0.16,
                  //                   height:
                  //                       MediaQuery.of(context).size.height * 0.18,
                  //                   child: Row(
                  //                     children: [
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 )
                  //               : SizedBox(
                  //                   width:
                  //                       MediaQuery.of(context).size.width * 0.11,
                  //                   height:
                  //                       MediaQuery.of(context).size.height * 0.13,
                  //                   child: Row(
                  //                     children: [
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                       Flexible(
                  //                         child: Image.asset(
                  //                           "assets/duskadam/whiteCard.png", // Updated to reflect animation or final image
                  //                           fit: BoxFit.cover,
                  //                         ),
                  //                       ),
                  //                     ],
                  //                   ),
                  //                 );
                  //         }
                  //       },
                  //     ),
                  //   ),
                  // ),
                  is1024x768
                      ? Positioned(
                        top: screenHeight * 0.18,
                        left: 10,
                        child: Container(
                          width: screenWidth * 0.42,
                          height: screenHeight * 0.55,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (PointerDownEvent event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        SoundManager.chipSound();
                                        setState(() {
                                          placeTotalCoin1 +=
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin1 > 0) {
                                            placeTotalCoin1 -=
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin1,
                                    image: 'assets/duskadam/24.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin2 =
                                              placeTotalCoin2 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin2 > 0) {
                                            placeTotalCoin2 =
                                                placeTotalCoin2 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin2,
                                    image: 'assets/duskadam/25.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin3 =
                                              placeTotalCoin3 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin3 > 0) {
                                            placeTotalCoin3 =
                                                placeTotalCoin3 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin3,
                                    image: 'assets/duskadam/26.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin4 =
                                              placeTotalCoin4 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin4 > 0) {
                                            placeTotalCoin4 =
                                                placeTotalCoin4 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin4,
                                    image: 'assets/duskadam/27.png',
                                    width: screenWidth * 0.09,
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin5 =
                                              placeTotalCoin5 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin5 > 0) {
                                            placeTotalCoin5 =
                                                placeTotalCoin5 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin5,
                                    image: 'assets/duskadam/28.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin6 =
                                              placeTotalCoin6 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin6 > 0) {
                                            placeTotalCoin6 =
                                                placeTotalCoin6 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin6,
                                    image: 'assets/duskadam/29.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin7 =
                                              placeTotalCoin7 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin7 > 0) {
                                            placeTotalCoin7 =
                                                placeTotalCoin7 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin7,
                                    image: 'assets/duskadam/30.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin8 =
                                              placeTotalCoin8 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin8 > 0) {
                                            placeTotalCoin8 =
                                                placeTotalCoin8 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin8,
                                    image: 'assets/duskadam/31.png',
                                    width: screenWidth * 0.09,
                                  ),
                                ],
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin9 =
                                              placeTotalCoin9 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin9 > 0) {
                                            placeTotalCoin9 =
                                                placeTotalCoin9 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin9,
                                    image: 'assets/duskadam/32.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin10 =
                                              placeTotalCoin10 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin10 > 0) {
                                            placeTotalCoin10 =
                                                placeTotalCoin10 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin10,
                                    image: 'assets/duskadam/33.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin11 =
                                              placeTotalCoin11 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin11 > 0) {
                                            placeTotalCoin11 =
                                                placeTotalCoin11 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin11,
                                    image: 'assets/duskadam/34.png',
                                    width: screenWidth * 0.09,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin12 =
                                              placeTotalCoin12 +
                                              downRowSelectedIndex;
                                          countFinalResult();
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          if (placeTotalCoin12 > 0) {
                                            placeTotalCoin12 =
                                                placeTotalCoin12 -
                                                downRowSelectedIndex;
                                            countFinalResult();
                                          }
                                        });
                                      }
                                    },
                                    coinTotal: placeTotalCoin12,
                                    image: 'assets/duskadam/35.png',
                                    width: screenWidth * 0.09,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                      : BlocBuilder<DasKaDamTimerCubit, DasKaDamTimerState>(
                        builder: (context, timerState) {
                          if (timerState is DasKaDamTimerUpdated) {
                            if (timerState.seconds <= 10) {
                              finalResult = 0;
                              upRowSelectedIndex = 0;
                              advanceArray.clear();
                              advanceArray = [];
                              isAdvArray = false;

                              placeTotalCoin1 = 0;
                              placeTotalCoin2 = 0;
                              placeTotalCoin3 = 0;
                              placeTotalCoin4 = 0;
                              placeTotalCoin5 = 0;
                              placeTotalCoin6 = 0;
                              placeTotalCoin7 = 0;
                              placeTotalCoin8 = 0;
                              placeTotalCoin9 = 0;
                              placeTotalCoin10 = 0;
                              placeTotalCoin11 = 0;
                              placeTotalCoin12 = 0;
                              // return Positioned(
                              //   top: screenHeight * 0.18,
                              //   left: 10,
                              //   child: Container(
                                 
                              //     width: screenWidth * 0.36,
                              //     child: Column(
                              //       crossAxisAlignment:
                              //           CrossAxisAlignment.start,
                              //       mainAxisAlignment:
                              //           MainAxisAlignment.spaceBetween,
                              //       children: [
                              //         Row(
                              //           mainAxisAlignment:
                              //               MainAxisAlignment.spaceBetween,
                              //           children: [
                              //             circularImage(
                              //               event: (PointerDownEvent event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin1 +=
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin1 > 0) {
                              //                       placeTotalCoin1 -=
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin1,
                              //               image: 'assets/duskadam/24.png',
                              //               width: screenWidth * 0.07,
                              //               isChecked: isChecked1,
                              //               // loHighNumber:isLowNumberChecked
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin2 =
                              //                         placeTotalCoin2 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin2 > 0) {
                              //                       placeTotalCoin2 =
                              //                           placeTotalCoin2 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin2,
                              //               image: 'assets/duskadam/25.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin3 =
                              //                         placeTotalCoin3 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin3 > 0) {
                              //                       placeTotalCoin3 =
                              //                           placeTotalCoin3 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin3,
                              //               image: 'assets/duskadam/26.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin4 =
                              //                         placeTotalCoin4 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin4 > 0) {
                              //                       placeTotalCoin4 =
                              //                           placeTotalCoin4 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin4,
                              //               image: 'assets/duskadam/27.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //           ],
                              //         ),
                              //         SizedBox(height: screenHeight * 0.01),
                              //         Row(
                              //           mainAxisAlignment:
                              //               MainAxisAlignment.spaceBetween,
                              //           children: [
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin5 =
                              //                         placeTotalCoin5 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin5 > 0) {
                              //                       placeTotalCoin5 =
                              //                           placeTotalCoin5 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin5,
                              //               image: 'assets/duskadam/28.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin6 =
                              //                         placeTotalCoin6 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin6 > 0) {
                              //                       placeTotalCoin6 =
                              //                           placeTotalCoin6 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin6,
                              //               image: 'assets/duskadam/29.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin7 =
                              //                         placeTotalCoin7 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin7 > 0) {
                              //                       placeTotalCoin7 =
                              //                           placeTotalCoin7 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin7,
                              //               image: 'assets/duskadam/30.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin8 =
                              //                         placeTotalCoin8 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin8 > 0) {
                              //                       placeTotalCoin8 =
                              //                           placeTotalCoin8 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin8,
                              //               image: 'assets/duskadam/31.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //           ],
                              //         ),
                              //         SizedBox(height: screenHeight * 0.01),
                              //         Row(
                              //           mainAxisAlignment:
                              //               MainAxisAlignment.spaceBetween,
                              //           children: [
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin9 =
                              //                         placeTotalCoin9 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin9 > 0) {
                              //                       placeTotalCoin9 =
                              //                           placeTotalCoin9 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin9,
                              //               image: 'assets/duskadam/32.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin10 =
                              //                         placeTotalCoin10 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin10 > 0) {
                              //                       placeTotalCoin10 =
                              //                           placeTotalCoin10 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin10,
                              //               image: 'assets/duskadam/33.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin11 =
                              //                         placeTotalCoin11 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin11 > 0) {
                              //                       placeTotalCoin11 =
                              //                           placeTotalCoin11 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin11,
                              //               image: 'assets/duskadam/34.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //             circularImage(
                              //               event: (event) {
                              //                 if (event.buttons ==
                              //                     kPrimaryMouseButton) {
                              //                   setState(() {
                              //                     placeTotalCoin12 =
                              //                         placeTotalCoin12 +
                              //                         downRowSelectedIndex;
                              //                     countFinalResult();
                              //                   });
                              //                 } else if (event.buttons ==
                              //                     kSecondaryMouseButton) {
                              //                   setState(() {
                              //                     if (placeTotalCoin12 > 0) {
                              //                       placeTotalCoin12 =
                              //                           placeTotalCoin12 -
                              //                           downRowSelectedIndex;
                              //                       countFinalResult();
                              //                     }
                              //                   });
                              //                 }
                              //               },
                              //               coinTotal: placeTotalCoin12,
                              //               image: 'assets/duskadam/35.png',
                              //               width: screenWidth * 0.07,
                              //             ),
                              //           ],
                              //         ),
                              //         Padding(
                              //           padding: const EdgeInsets.all(18.0),
                              //           child: Row(
                              //             mainAxisAlignment:
                              //                 MainAxisAlignment.spaceBetween,
                              //             children: [
                              //               SizedBox(width: 10),
                              //               Container(
                              //                 width: 50,
                              //                 height: 50,
                              //                 color: Color(0xFF74b174),
                              //                 child: Checkbox(
                              //                   side: BorderSide.none,
                              //                   value: isChecked1,
                              //                   activeColor: Color(0xFF74b174),
                              //                   onChanged: (value) {
                              //                     isChecked1 = value!;
                              //                   },
                              //                 ),
                              //               ),
                              //               Container(
                              //                 width: 50,
                              //                 height: 50,
                              //                 color: Color(0xFFd1248f),
                              //                 child: Checkbox(
                              //                   side: BorderSide.none,
                              //                   value: isChecked2,
                              //                   activeColor: Color(0xFFd1248f),
                              //                   onChanged: (value) {
                              //                     isChecked2 = value!;
                              //                   },
                              //                 ),
                              //               ),
                              //               Container(
                              //                 width: 50,
                              //                 height: 50,
                              //                 color: Color(0xFFc0952c),
                              //                 child: Checkbox(
                              //                   side: BorderSide.none,
                              //                   value: isChecked3,
                              //                   activeColor: Color(0xFFc0952c),
                              //                   onChanged: (value) {
                              //                     isChecked3 = value!;
                              //                   },
                              //                 ),
                              //               ),
                              //               Container(
                              //                 width: 50,
                              //                 height: 50,
                              //                 color: Color(0xFF946ffd),
                              //                 child: Checkbox(
                              //                   side: BorderSide.none,
                              //                   value: isChecked4,
                              //                   activeColor: Color(0xFF946ffd),
                              //                   onChanged: (value) {
                              //                     isChecked4 = value!;
                              //                   },
                              //                 ),
                              //               ),
                              //               SizedBox(width: 10),
                              //             ],
                              //           ),
                              //         ),
                              //       ],
                              //     ),
                              //   ),
                              // );
                            }
                          }

                          return Positioned(
                            top: is2688x1664?screenHeight * 0.16 :screenHeight * 0.18,
                            left: 10,
                            child: Container(
                              // color: Colors.red,
                              width: is2688x1664?screenWidth * 0.43 :screenWidth * 0.36,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      circularImage(
                                        event: (PointerDownEvent event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin1 +=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin1 > 0) {
                                                placeTotalCoin1 -=
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin1,
                                        image: 'assets/duskadam/24.png',
                                        width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin2 =
                                                  placeTotalCoin2 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin2 > 0) {
                                                placeTotalCoin2 =
                                                    placeTotalCoin2 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin2,
                                        image: 'assets/duskadam/25.png',
                                        width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin3 =
                                                  placeTotalCoin3 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin3 > 0) {
                                                placeTotalCoin3 =
                                                    placeTotalCoin3 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin3,
                                        image: 'assets/duskadam/26.png',
                                        width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin4 =
                                                  placeTotalCoin4 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin4 > 0) {
                                                placeTotalCoin4 =
                                                    placeTotalCoin4 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin4,
                                        image: 'assets/duskadam/27.png',
                                         width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.01),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin5 =
                                                  placeTotalCoin5 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin5 > 0) {
                                                placeTotalCoin5 =
                                                    placeTotalCoin5 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin5,
                                        image: 'assets/duskadam/28.png',
                                       width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin6 =
                                                  placeTotalCoin6 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin6 > 0) {
                                                placeTotalCoin6 =
                                                    placeTotalCoin6 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin6,
                                        image: 'assets/duskadam/29.png',
                                        width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin7 =
                                                  placeTotalCoin7 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin7 > 0) {
                                                placeTotalCoin7 =
                                                    placeTotalCoin7 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin7,
                                        image: 'assets/duskadam/30.png',
                                      width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin8 =
                                                  placeTotalCoin8 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin8 > 0) {
                                                placeTotalCoin8 =
                                                    placeTotalCoin8 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin8,
                                        image: 'assets/duskadam/31.png',
                                       width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.01),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin9 =
                                                  placeTotalCoin9 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin9 > 0) {
                                                placeTotalCoin9 =
                                                    placeTotalCoin9 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin9,
                                        image: 'assets/duskadam/32.png',
                                         width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin10 =
                                                  placeTotalCoin10 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin10 > 0) {
                                                placeTotalCoin10 =
                                                    placeTotalCoin10 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin10,
                                        image: 'assets/duskadam/33.png',
                                       width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin11 =
                                                  placeTotalCoin11 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin11 > 0) {
                                                placeTotalCoin11 =
                                                    placeTotalCoin11 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin11,
                                        image: 'assets/duskadam/34.png',
                                        width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                      circularImage(
                                        event: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin12 =
                                                  placeTotalCoin12 +
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          } else if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              if (placeTotalCoin12 > 0) {
                                                placeTotalCoin12 =
                                                    placeTotalCoin12 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              }
                                            });
                                          }
                                        },
                                        coinTotal: placeTotalCoin12,
                                        image: 'assets/duskadam/35.png',
                                       width: is2688x1664?screenWidth * 0.08 : screenWidth * 0.07,
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5),
                                  Padding(
                                    padding:  EdgeInsets.symmetric(
                                      horizontal: is2688x1664?70.0: 30.0,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        // SizedBox(
                                        //   width: 1,
                                        // ),
                                        Listener(
                                          onPointerDown: (
                                            PointerDownEvent event,
                                          ) {
                                            if (event.kind ==
                                                PointerDeviceKind.mouse) {
                                              if (event.buttons ==
                                                  kPrimaryMouseButton) {
                                                setState(() {
                                                  isChecked1 = true;
                                                  placeTotalCoin1 +=
                                                      downRowSelectedIndex;

                                                  placeTotalCoin5 =
                                                      placeTotalCoin5 +
                                                      downRowSelectedIndex;

                                                  placeTotalCoin9 =
                                                      placeTotalCoin9 +
                                                      downRowSelectedIndex;
                                                  countFinalResult();
                                                });
                                              }
                                              if (event.buttons ==
                                                  kSecondaryMouseButton) {
                                                setState(() {
                                                  placeTotalCoin1 -=
                                                      downRowSelectedIndex;

                                                  placeTotalCoin5 =
                                                      placeTotalCoin5 -
                                                      downRowSelectedIndex;

                                                  placeTotalCoin9 =
                                                      placeTotalCoin9 -
                                                      downRowSelectedIndex;
                                                  countFinalResult();
                                                  if (finalResult <= 0) {
                                                    isChecked1 = false;
                                                    placeTotalCoin1 = 0;
                                                    placeTotalCoin5 = 0;
                                                    placeTotalCoin9 = 0;
                                                  }
                                                });
                                              }
                                            }
                                          },
                                          child: Container(
                                         width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                            color: Color(0xFF74b174),
                                            child: Checkbox(
                                              side: BorderSide.none,
                                              value: isChecked1,
                                              activeColor: Color(0xFF74b174),
                                              onChanged: (value) {
                                                // isChecked1 = value!;
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        Listener(
                                          onPointerDown: (event) {
                                            if (event.kind ==
                                                PointerDeviceKind.mouse) {
                                              if (event.buttons ==
                                                  kPrimaryMouseButton) {
                                                setState(() {
                                                  isChecked2 = true;
                                                  placeTotalCoin2 +=
                                                      downRowSelectedIndex;

                                                  placeTotalCoin6 =
                                                      placeTotalCoin6 +
                                                      downRowSelectedIndex;

                                                  placeTotalCoin10 =
                                                      placeTotalCoin10 +
                                                      downRowSelectedIndex;
                                                  countFinalResult();
                                                });
                                              }
                                              if (event.buttons ==
                                                  kSecondaryMouseButton) {
                                                setState(() {
                                                  placeTotalCoin2 -=
                                                      downRowSelectedIndex;

                                                  placeTotalCoin6 =
                                                      placeTotalCoin6 -
                                                      downRowSelectedIndex;

                                                  placeTotalCoin10 =
                                                      placeTotalCoin10 -
                                                      downRowSelectedIndex;
                                                  countFinalResult();
                                                  if (finalResult <= 0) {
                                                    isChecked2 = false;
                                                    placeTotalCoin2 = 0;
                                                    placeTotalCoin6 = 0;
                                                    placeTotalCoin10 = 0;
                                                  }
                                                });
                                              }
                                            }
                                          },
                                          child: Container(
                                         width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                            color: Color(0xFFd1248f),
                                            child: Checkbox(
                                              side: BorderSide.none,
                                              value: isChecked2,
                                              activeColor: Color(0xFFd1248f),
                                              onChanged: (value) {
                                                // isChecked2 = value!;
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        Listener(
                                          onPointerDown: (event) {
                                            if (event.buttons ==
                                                kPrimaryMouseButton) {
                                              setState(() {
                                                isChecked3 = true;
                                                placeTotalCoin3 +=
                                                    downRowSelectedIndex;

                                                placeTotalCoin7 =
                                                    placeTotalCoin7 +
                                                    downRowSelectedIndex;

                                                placeTotalCoin11 =
                                                    placeTotalCoin11 +
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              });
                                            }
                                            if (event.buttons ==
                                                kSecondaryMouseButton) {
                                              setState(() {
                                                placeTotalCoin3 -=
                                                    downRowSelectedIndex;

                                                placeTotalCoin7 =
                                                    placeTotalCoin7 -
                                                    downRowSelectedIndex;

                                                placeTotalCoin11 =
                                                    placeTotalCoin11 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                                if (finalResult <= 0) {
                                                  isChecked3 = false;
                                                  placeTotalCoin3 = 0;
                                                  placeTotalCoin7 = 0;
                                                  placeTotalCoin11 = 0;
                                                }
                                              });
                                            }
                                          },
                                          child: Container(
                                            width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                            color: Color(0xFFc0952c),
                                            child: Checkbox(
                                              side: BorderSide.none,
                                              value: isChecked3,
                                              activeColor: Color(0xFFc0952c),
                                              onChanged: (value) {
                                                // isChecked3 = value!;
                                              },
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        Listener(
                                          onPointerDown: (event) {
                                            if (event.buttons ==
                                                kPrimaryMouseButton) {
                                              setState(() {
                                                isChecked4 = true;
                                                placeTotalCoin4 +=
                                                    downRowSelectedIndex;

                                                placeTotalCoin8 =
                                                    placeTotalCoin8 +
                                                    downRowSelectedIndex;

                                                placeTotalCoin12 =
                                                    placeTotalCoin12 +
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                              });
                                            }
                                            if (event.buttons ==
                                                kSecondaryMouseButton) {
                                              setState(() {
                                                placeTotalCoin4 -=
                                                    downRowSelectedIndex;

                                                placeTotalCoin8 =
                                                    placeTotalCoin8 -
                                                    downRowSelectedIndex;

                                                placeTotalCoin12 =
                                                    placeTotalCoin12 -
                                                    downRowSelectedIndex;
                                                countFinalResult();
                                                if (finalResult <= 0) {
                                                  isChecked4 = false;
                                                  placeTotalCoin4 = 0;
                                                  placeTotalCoin8 = 0;
                                                  placeTotalCoin12 = 0;
                                                }
                                              });
                                            }
                                          },
                                          child: Container(
                                        width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                            color: Color(0xFF946ffd),
                                            child: Checkbox(
                                              side: BorderSide.none,
                                              value: isChecked4,
                                              activeColor: Color(0xFF946ffd),
                                              onChanged: (value) {
                                                // isChecked4 = value!;
                                              },
                                            ),
                                          ),
                                        ),
                                        // SizedBox(
                                        //   width: 1,
                                        // ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),

                  is1024x768
                      ? Positioned(
                        top: screenHeight * 0.28,
                        left: screenWidth * 0.44,
                        child: Row(
                          children: [
                            Container(
                              height: height * 0.5,
                              width: 50,
                              // color: Colors.green,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 30,
                                    height: 30,
                                    color: Color(0xFFd1248f),
                                    child: Checkbox(
                                      side: BorderSide.none,
                                      value: isChecked2,
                                      activeColor: Color(0xFFd1248f),
                                      onChanged: (value) {
                                        isChecked2 = value!;
                                      },
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    color: Color(0xFFc0952c),
                                    child: Checkbox(
                                      side: BorderSide.none,
                                      value: isChecked3,
                                      activeColor: Color(0xFFc0952c),
                                      onChanged: (value) {
                                        isChecked3 = value!;
                                      },
                                    ),
                                  ),
                                  Container(
                                    width: 30,
                                    height: 30,
                                    color: Color(0xFF946ffd),
                                    child: Checkbox(
                                      side: BorderSide.none,
                                      value: isChecked4,
                                      activeColor: Color(0xFF946ffd),
                                      onChanged: (value) {
                                        isChecked4 = value!;
                                      },
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              height: height * 0.5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 80,),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Listener(
                                        onPointerDown: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                          
                                              isLowNumberChecked = true;
                                              placeTotalCoin1 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin2 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin3 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin4 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin5 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin6 +=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          }
                                          if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin1 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin2 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin3 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin4 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin5 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin6 -=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                              if (finalResult <= 0) {
                                                isLowNumberChecked = false;

                                                placeTotalCoin1 = 0;
                                                placeTotalCoin2 = 0;
                                                placeTotalCoin3 = 0;
                                                placeTotalCoin4 = 0;
                                                placeTotalCoin5 = 0;
                                                placeTotalCoin6 = 0;
                                              }
                                            });
                                          }
                                        },
                                        child: Container(
                                          width: 30,
                                          height: 30,
                                          color: Color(0xFF74b174),
                                          child: Checkbox(
                                            side: BorderSide.none,
                                            value: isLowNumberChecked,
                                            activeColor: Color(0xFF74b174),
                                            onChanged: (value) {
                                              // isLowNumberChecked = value!;
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "Low",
                                        style: TextStyle(
                                          color: Color(0xFF74b174),
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.08),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Listener(
                                        onPointerDown: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              isHighNumberChecked = true;
                                              placeTotalCoin7 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin8 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin9 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin10 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin11 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin12 +=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          }
                                          if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin7 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin8 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin9 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin10 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin11 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin12 -=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                              if (finalResult <= 0) {
                                                isHighNumberChecked = false;

                                                placeTotalCoin7 = 0;
                                                placeTotalCoin8 = 0;
                                                placeTotalCoin9 = 0;
                                                placeTotalCoin10 = 0;
                                                placeTotalCoin11 = 0;
                                                placeTotalCoin12 = 0;
                                              }
                                            });
                                          }
                                        },

                                        child: Container(
                                          width: 30,
                                          height: 30,
                                          color: Colors.red,
                                          child: Checkbox(
                                            side: BorderSide.none,
                                            value: isHighNumberChecked,
                                            activeColor: Colors.red,
                                            onChanged: (value) {
                                              // isHighNumberChecked = value!;
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "High",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                      : Positioned(
                        //kalu
                        top:is2688x1664?screenHeight*0.25: screenHeight * 0.27,
                        left: is2688x1664?screenWidth * 0.46 :screenWidth * 0.38,
                        child: Row(
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // SizedBox(height: height * 0.08),
                            Container(
                              height: height * 0.5,
                              width:is2688x1664? screenWidth * 0.04 :50,
                              // color: Colors.green,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Listener(
                                    onPointerDown: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          // print("------------------- hello LOW");
                                          is1234Checked = true;
                                          placeTotalCoin1 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin2 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin3 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin4 +=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                        });
                                      }
                                      if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin1 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin2 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin3 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin4 -=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                          if (finalResult <= 0) {
                                            is1234Checked = false;

                                            placeTotalCoin1 = 0;
                                            placeTotalCoin2 = 0;
                                            placeTotalCoin3 = 0;
                                            placeTotalCoin4 = 0;
                                          }
                                        });
                                      }
                                    },
                                    child: Container(
                                      width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                      color: Color(0xFF000000),
                                      child: Checkbox(
                                        side: BorderSide.none,
                                        value: is1234Checked,
                                        activeColor: Color(0xFF000000),
                                        onChanged: (value) {
                                          // is1234Checked = value!;
                                        },
                                      ),
                                    ),
                                  ),
                                  Listener(
                                    onPointerDown: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          // print("------------------- hello LOW");
                                          is5678Checked = true;
                                          placeTotalCoin5 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin6 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin7 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin8 +=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                        });
                                      }
                                      if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin5 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin6 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin7 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin8 -=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                          if (finalResult <= 0) {
                                            is5678Checked = false;

                                            placeTotalCoin5 = 0;
                                            placeTotalCoin6 = 0;
                                            placeTotalCoin7 = 0;
                                            placeTotalCoin8 = 0;
                                          }
                                        });
                                      }
                                    },
                                    child: Container(
                                     width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                      color: Color(0xFF000000),
                                      child: Checkbox(
                                        side: BorderSide.none,
                                        value: is5678Checked,
                                        activeColor: Color(0xFF000000),
                                        onChanged: (value) {
                                          // is5678Checked = value!;
                                        },
                                      ),
                                    ),
                                  ),
                                  Listener(
                                    onPointerDown: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          // print("------------------- hello LOW");
                                          is9101112Checked = true;
                                          placeTotalCoin9 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin10 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin11 +=
                                              downRowSelectedIndex;
                                          placeTotalCoin12 +=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                        });
                                      }
                                      if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        setState(() {
                                          placeTotalCoin9 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin10 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin11 -=
                                              downRowSelectedIndex;
                                          placeTotalCoin12 -=
                                              downRowSelectedIndex;

                                          countFinalResult();
                                          if (finalResult <= 0) {
                                            is9101112Checked = false;

                                            placeTotalCoin9 = 0;
                                            placeTotalCoin10 = 0;
                                            placeTotalCoin11 = 0;
                                            placeTotalCoin12 = 0;
                                          }
                                        });
                                      }
                                    },
                                    child: Container(
                                     width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                      color: Color(0xFF000000),
                                      child: Checkbox(
                                        side: BorderSide.none,
                                        value: is9101112Checked,
                                        activeColor: Color(0xFF000000),
                                        onChanged: (value) {
                                          // is9101112Checked = value!;
                                        },
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              // color: Colors.red,
                              height: height * 0.5,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(height: screenHeight * 0.12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Listener(
                                        onPointerDown: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                             
                                              isLowNumberChecked = true;
                                              placeTotalCoin1 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin2 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin3 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin4 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin5 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin6 +=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          }
                                          if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin1 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin2 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin3 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin4 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin5 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin6 -=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                              if (finalResult <= 0) {
                                                isLowNumberChecked = false;

                                                placeTotalCoin1 = 0;
                                                placeTotalCoin2 = 0;
                                                placeTotalCoin3 = 0;
                                                placeTotalCoin4 = 0;
                                                placeTotalCoin5 = 0;
                                                placeTotalCoin6 = 0;
                                              }
                                            });
                                          }
                                        },
                                        child: Container(
                                         width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                          color: Color(0xFF74b174),
                                          child: Checkbox(
                                            side: BorderSide.none,
                                            value: isLowNumberChecked,
                                            activeColor: Color(0xFF74b174),
                                            onChanged: (value) {
                                              // isLowNumberChecked = value!;
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "Low",
                                        style: TextStyle(
                                          color: Color(0xFF74b174),
                                          fontSize: is2688x1664?16.sp:18,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: screenHeight * 0.05),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Listener(
                                        onPointerDown: (event) {
                                          if (event.buttons ==
                                              kPrimaryMouseButton) {
                                            setState(() {
                                              // print("------------------- hello LOW");
                                              isHighNumberChecked = true;
                                              placeTotalCoin7 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin8 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin9 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin10 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin11 +=
                                                  downRowSelectedIndex;
                                              placeTotalCoin12 +=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                            });
                                          }
                                          if (event.buttons ==
                                              kSecondaryMouseButton) {
                                            setState(() {
                                              placeTotalCoin7 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin8 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin9 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin10 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin11 -=
                                                  downRowSelectedIndex;
                                              placeTotalCoin12 -=
                                                  downRowSelectedIndex;
                                              countFinalResult();
                                              if (finalResult <= 0) {
                                                isHighNumberChecked = false;

                                                placeTotalCoin7 = 0;
                                                placeTotalCoin8 = 0;
                                                placeTotalCoin9 = 0;
                                                placeTotalCoin10 = 0;
                                                placeTotalCoin11 = 0;
                                                placeTotalCoin12 = 0;
                                              }
                                            });
                                          }
                                        },
                                        child: Container(
                                       width:is2688x1664?60: 30,
                                      height: is2688x1664?60: 30,
                                          color: Colors.red,
                                          child: Checkbox(
                                            side: BorderSide.none,
                                            value: isHighNumberChecked,
                                            activeColor: Colors.red,
                                            onChanged: (value) {
                                              // isHighNumberChecked = value!;
                                            },
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        "High",
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: is2688x1664?16.sp:18,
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

                  Positioned(
                    bottom: is2688x1664?screenHeight * 0.2 :screenHeight * 0.18,
                    left: is2688x1664? screenWidth * 0.16:screenWidth * 0.1,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Listener(
                          onPointerDown: (event) {
                            if (event.buttons == kPrimaryMouseButton) {
                              setState(() {
                                placeTotalCoin2 += downRowSelectedIndex;
                                placeTotalCoin4 += downRowSelectedIndex;
                                placeTotalCoin6 += downRowSelectedIndex;
                                placeTotalCoin8 += downRowSelectedIndex;
                                placeTotalCoin10 += downRowSelectedIndex;
                                placeTotalCoin12 += downRowSelectedIndex;
                                countFinalResult();
                              });
                            }
                            if (event.buttons == kSecondaryMouseButton) {
                              setState(() {
                                placeTotalCoin2 -= downRowSelectedIndex;
                                placeTotalCoin4 -= downRowSelectedIndex;
                                placeTotalCoin6 -= downRowSelectedIndex;
                                placeTotalCoin8 -= downRowSelectedIndex;
                                placeTotalCoin10 -= downRowSelectedIndex;
                                placeTotalCoin12 -= downRowSelectedIndex;
                                countFinalResult();
                                if (finalResult <= 0) {
                                  placeTotalCoin2 = 0;
                                  placeTotalCoin4 = 0;
                                  placeTotalCoin6 = 0;
                                  placeTotalCoin8 = 0;
                                  placeTotalCoin10 = 0;
                                  placeTotalCoin12 = 0;
                                }
                              });
                            }
                          },
                          child: Container(
                            
                            padding: EdgeInsets.all(5),
                            width: is2688x1664?150: 100,
                            height: is2688x1664?60 :30,
                            color: Color(0xFF74b174),
                            child: Text(
                              
                              "EVEN",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFFFFFFFF),
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Listener(
                          onPointerDown: (event) {
                            if (event.buttons == kPrimaryMouseButton) {
                              setState(() {
                                placeTotalCoin1 += downRowSelectedIndex;
                                placeTotalCoin3 += downRowSelectedIndex;
                                placeTotalCoin5 += downRowSelectedIndex;
                                placeTotalCoin7 += downRowSelectedIndex;
                                placeTotalCoin9 += downRowSelectedIndex;
                                placeTotalCoin11 += downRowSelectedIndex;
                                countFinalResult();
                              });
                            }
                            if (event.buttons == kSecondaryMouseButton) {
                              setState(() {
                                placeTotalCoin1 -= downRowSelectedIndex;
                                placeTotalCoin3 -= downRowSelectedIndex;
                                placeTotalCoin5 -= downRowSelectedIndex;
                                placeTotalCoin7 -= downRowSelectedIndex;
                                placeTotalCoin9 -= downRowSelectedIndex;
                                placeTotalCoin11 -= downRowSelectedIndex;
                                countFinalResult();
                                if (finalResult <= 0) {
                                  placeTotalCoin1 = 0;
                                  placeTotalCoin3 = 0;
                                  placeTotalCoin5 = 0;
                                  placeTotalCoin7 = 0;
                                  placeTotalCoin9 = 0;
                                  placeTotalCoin11 = 0;
                                }
                              });
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                                width: is2688x1664?150: 100,
                            height: is2688x1664?60 :30,
                            color: Colors.red,
                            child: Text(
                              "ODD",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12.sp,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ), //////////

                  Positioned(
                    right: 5,
                    top: screenHeight * 0.11,
                    child: SizedBox(child: AccountScreenTable()),
                  ),

                  is1024x768
                      ? 
                      Positioned(
                        bottom: screenHeight * 0.01,
                        left: 10,
                        child: SizedBox(
                          width: screenWidth * 0.47,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 10;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 10,
                                    greenCoin: 'assets/duskadam/coin10.png',
                                    image: 'assets/duskadam/10rs.png',
                                    width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 20;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 20,
                                    greenCoin: 'assets/duskadam/coin20.png',
                                    image: 'assets/duskadam/20rs.png',
                                   width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 30;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                        print('Right Click Detected 50');
                                      }
                                    },
                                    downRowindex: 30,
                                    greenCoin: 'assets/duskadam/coin30.png',
                                    image: 'assets/duskadam/30rs.png',
                                  width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 50;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 50,
                                    greenCoin: 'assets/duskadam/coin50.png',
                                    image: 'assets/duskadam/50rs.png',
                                   width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 100;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 100,
                                    greenCoin: 'assets/duskadam/coin100.png',
                                    image: 'assets/duskadam/100rs.png',
                                   width: screenWidth * 0.05,
                                  ),
                                  // circularImage(
                                  //   event: (event) {
                                  //     if (event.buttons == kPrimaryMouseButton) {
                                  //       setState(() {
                                  //         downRowSelectedIndex = 1000;
                                  //       });
                                  //     } else if (event.buttons ==
                                  //         kSecondaryMouseButton) {}
                                  //   },
                                  //   downRowindex: 1000,
                                  //   greenCoin: 'assets/duskadam/coin1000.png',
                                  //   image: 'assets/duskadam/1krs.png',
                                  //   width: screenWidth * 0.05,
                                  // ),
                                ],
                              ),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 150;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 150,
                                    greenCoin: 'assets/duskadam/coin150.png',
                                    image: 'assets/duskadam/150rs.png',
                                  width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 200;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 200,
                                    greenCoin: 'assets/duskadam/coin200.png',
                                    image: 'assets/duskadam/200rs.png',
                                 width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 300;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                        print('Right Click Detected 50');
                                      }
                                    },
                                    downRowindex: 300,
                                    greenCoin: 'assets/duskadam/coin300.png',
                                    image: 'assets/duskadam/300rs.png',
                                  width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 400;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 400,
                                    greenCoin: 'assets/duskadam/coin400.png',
                                    image: 'assets/duskadam/400rs.png',
                                    width: screenWidth * 0.05,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 500;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 500,
                                    greenCoin: 'assets/duskadam/coin500.png',
                                    image: 'assets/duskadam/500rs.png',
                                   width: screenWidth * 0.05,
                                  ),
                                  // circularImage(
                                  //   event: (event) {
                                  //     if (event.buttons ==
                                  //         kPrimaryMouseButton) {
                                  //       setState(() {
                                  //         downRowSelectedIndex = 1000;
                                  //       });
                                  //     } else if (event.buttons ==
                                  //         kSecondaryMouseButton) {}
                                  //   },
                                  //   downRowindex: 1000,
                                  //   greenCoin: 'assets/duskadam/coin1000.png',
                                  //   image: 'assets/duskadam/1krs.png',
                                  //   width: screenWidth * 0.05,
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                      : Positioned(
                        bottom: screenHeight * 0.02,
                        left: 10,
                        child: Container(
                          // color: Colors.yellow,
                          width: screenWidth * 0.4,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 10;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 10,
                                    greenCoin: 'assets/duskadam/coin10.png',
                                    image: 'assets/duskadam/10rs.png',
                                    width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 20;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 20,
                                    greenCoin: 'assets/duskadam/coin20.png',
                                    image: 'assets/duskadam/20rs.png',
                                      width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 30;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                        print('Right Click Detected 50');
                                      }
                                    },
                                    downRowindex: 30,
                                    greenCoin: 'assets/duskadam/coin30.png',
                                    image: 'assets/duskadam/30rs.png',
                                     width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 50;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 50,
                                    greenCoin: 'assets/duskadam/coin50.png',
                                    image: 'assets/duskadam/50rs.png',
                                      width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 100;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 100,
                                    greenCoin: 'assets/duskadam/coin100.png',
                                    image: 'assets/duskadam/100rs.png',
                                        width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  // circularImage(
                                  //   event: (event) {
                                  //     if (event.buttons == kPrimaryMouseButton) {
                                  //       setState(() {
                                  //         downRowSelectedIndex = 1000;
                                  //       });
                                  //     } else if (event.buttons ==
                                  //         kSecondaryMouseButton) {}
                                  //   },
                                  //   downRowindex: 1000,
                                  //   greenCoin: 'assets/duskadam/coin1000.png',
                                  //   image: 'assets/duskadam/1krs.png',
                                  //   width: screenWidth * 0.05,
                                  // ),
                                ],
                              ),
                              SizedBox(height: 10,),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 150;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 150,
                                    greenCoin: 'assets/duskadam/coin150.png',
                                    image: 'assets/duskadam/150rs.png',
                                      width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 200;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                      }
                                    },
                                    downRowindex: 200,
                                    greenCoin: 'assets/duskadam/coin200.png',
                                    image: 'assets/duskadam/200rs.png',
                                    width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 300;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {
                                        // Right-click event
                                        print('Right Click Detected 50');
                                      }
                                    },
                                    downRowindex: 300,
                                    greenCoin: 'assets/duskadam/coin300.png',
                                    image: 'assets/duskadam/300rs.png',
                                    width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 400;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 400,
                                    greenCoin: 'assets/duskadam/coin400.png',
                                    image: 'assets/duskadam/400rs.png',
                                       width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  circularImage(
                                    event: (event) {
                                      if (event.buttons ==
                                          kPrimaryMouseButton) {
                                        setState(() {
                                          downRowSelectedIndex = 500;
                                        });
                                      } else if (event.buttons ==
                                          kSecondaryMouseButton) {}
                                    },
                                    downRowindex: 500,
                                    greenCoin: 'assets/duskadam/coin500.png',
                                    image: 'assets/duskadam/500rs.png',
                                       width : is2688x1664? screenWidth * 0.04:screenWidth * 0.03,
                                  ),
                                  // circularImage(
                                  //   event: (event) {
                                  //     if (event.buttons ==
                                  //         kPrimaryMouseButton) {
                                  //       setState(() {
                                  //         downRowSelectedIndex = 1000;
                                  //       });
                                  //     } else if (event.buttons ==
                                  //         kSecondaryMouseButton) {}
                                  //   },
                                  //   downRowindex: 1000,
                                  //   greenCoin: 'assets/duskadam/coin1000.png',
                                  //   image: 'assets/duskadam/1krs.png',
                                  //   width: screenWidth * 0.05,
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                  is1024x768
                      ? Positioned(
                        bottom: screenHeight * 0.01,
                        right: screenWidth * 0.32,
                        child: SizedBox(
                          height: screenWidth * 0.12,
                          width: screenWidth * 0.18,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/duskadam/total.png",
                                fit: BoxFit.contain,
                              ),
                              finalResult > 0
                                  ? Text(
                                    textAlign: TextAlign.center,
                                    "$finalResult",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                  : Container(),
                            ],
                          ),
                        ),
                      )
                      : Positioned(
                        bottom: screenHeight * 0.01,
                        right: screenWidth * 0.348,
                        child: SizedBox(
                          height: screenWidth * 0.09,
                          width: screenWidth * 0.14,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/duskadam/total.png",
                                fit: BoxFit.contain,
                              ),
                              BlocBuilder<
                                DasKaDamTimerCubit,
                                DasKaDamTimerState
                              >(
                                builder: (context, timerState) {
                                  if (timerState is DasKaDamTimerUpdated) {
                                    if (timerState.seconds == 10) {
                                      return Container();
                                    }
                                  }
                                  return finalResult > 0
                                      ? Text(
                                        textAlign: TextAlign.center,
                                        "$finalResult",
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      )
                                      : Container();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                  is1024x768
                      ? Positioned(
                        bottom: screenHeight * 0.18,
                        right: screenWidth * 0.345,
                        child: SizedBox(
                          // color: Colors.red,
                          height: screenWidth * 0.029,
                          width: screenWidth * 0.19,
                          child: Row(
                            children: [
                              // Image widget
                              Image.asset(
                                'assets/duskadam/br1.png',
                                width: screenWidth * 0.045,
                                height: screenHeight * 0.08,
                              ),
                              SizedBox(width: 10),

                              Expanded(
                                child: SizedBox(
                                  height: screenHeight * 0.035,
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
                                          .read<ClaimTicketCubit>()
                                          .initializeClaimTicketSocket(
                                            context,
                                            _barcodeController.text,
                                            screenWidth,
                                            screenHeight,
                                            "daskadam",
                                            1,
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
                                    decoration: const InputDecoration(
                                      counterText:
                                          "", // Hide default character counter
                                      errorStyle: TextStyle(color: Colors.red),
                                      hintText: '',
                                      hintStyle: TextStyle(fontSize: 12),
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
                            ],
                          ),
                        ),
                      )
                      : Positioned(
                        bottom: screenHeight * 0.15,
                        right: screenWidth * 0.36,
                        child: SizedBox(
                          // color: Colors.red,
                          height: screenWidth * 0.029,
                          width: screenWidth * 0.17,
                          child: Row(
                            children: [
                              // Image widget
                              Image.asset(
                                'assets/duskadam/br1.png',
                                width: screenWidth * 0.045,
                                height: screenHeight * 0.08,
                              ),
                              SizedBox(width: 10),

                              Expanded(
                                child: SizedBox(
                                  height: screenHeight * 0.035,
                                  child: TextFormField(
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return "This field cannot be empty";
                                      } else if (value.length != 6) {
                                        return "Must be exactly 6 digits";
                                      } else if (!RegExp(
                                        r'^\d{6}$',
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
                                          .read<ClaimTicketCubit>()
                                          .initializeClaimTicketSocket(
                                            context,
                                            _barcodeController.text,
                                            screenWidth,
                                            screenHeight,
                                            "daskadam",
                                            1,
                                          );

                                      setState(() {
                                        _barcodeController.text = "";
                                      });
                                    },
                                    cursorHeight:is2688x1664?15 :12,
                                    style:  TextStyle(
                                      fontSize:is2688x1664?20: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    decoration: const InputDecoration(
                                      counterText:
                                          "", // Hide default character counter
                                      errorStyle: TextStyle(color: Colors.red),
                                      hintText: '',
                                      hintStyle: TextStyle(fontSize: 12),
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
                            ],
                          ),
                        ),
                      ),
                  is1024x768
                      ? Positioned(
                        top: screenHeight * 0.26,
                        right: screenWidth * 0.29,
                        child: SizedBox(
                          height: screenWidth * 0.25,
                          width: screenWidth * 0.18,
                          // color: Colors.red,
                          child: Column(
                            children: [
                              BlocBuilder<
                                DasKaDamTimerCubit,
                                DasKaDamTimerState
                              >(
                                builder: (context, state) {
                                  bool isButtonEnabled =
                                      false; // Default state (disabled)

                                  if (state is DasKaDamTimerUpdated) {
                                    isButtonEnabled =
                                        state.seconds >=
                                        10; // Enable button if seconds >= 10
                                  } else {
                                    isButtonEnabled = false;
                                  }

                                  return BlocBuilder<
                                    BalanceUpdateCubit,
                                    BalanceUpdateState
                                  >(
                                    builder: (context, balancestate) {
                                      if (balancestate is BalanceLoaded) {
                                        // print(
                                        //     "Balance updated print button: ${balancestate.balance}");
                                        compareBalance = int.parse(
                                          balancestate.balance,
                                        );

                                        return GestureDetector(
                                          onTap:
                                              isButtonEnabled
                                                  ? () {
                                                    if (finalResult >
                                                        compareBalance) {
                                                      showLowBalanceDialog(
                                                        context,
                                                      );
                                                      // ScaffoldMessenger.of(
                                                      //   context,
                                                      // ).showSnackBar(
                                                      //   SnackBar(
                                                      //     content: Text(
                                                      //       textAlign:
                                                      //           TextAlign
                                                      //               .center,
                                                      //       "Insufficient Balance.. $compareBalance",
                                                      //     ),
                                                      //     duration: Duration(
                                                      //       seconds: 2,
                                                      //     ),
                                                      //   ),
                                                      // );
                                                      resetAllData1();
                                                    } else if (finalResult >
                                                            0 &&
                                                        finalResult <
                                                            compareBalance) {
                                                      printBetData(
                                                        isAdvArray,
                                                        advanceArray,
                                                      );
                                                    } else {
                                                      print(
                                                        "Please, place a bet...",
                                                      );
                                                    }
                                                  }
                                                  : () {},
                                          child: Container(
                                            width: 100,
                                            height: 100,
                                            child: Image.asset(
                                              "assets/duskadam/colorprint.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    },
                                  );
                                },
                              ),
                              SizedBox(height: screenHeight * 0.04),
                              GestureDetector(
                                onTap: () {
                                  resetAllData1();
                                },
                                child: Container(
                                  width: 100,
                                  height: 100,
                                  child: Image.asset(
                                    "assets/duskadam/redpage.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      : Positioned(
                        top: screenHeight * 0.26,
                        right: screenWidth * 0.29,
                        child: Container(
                          height:  screenWidth * 0.25,
                          width: is2688x1664? screenWidth *0.15: screenWidth * 0.18,
                          // color: Colors.red,
                          child: Column(
                            children: [
                              BlocBuilder<
                                DasKaDamTimerCubit,
                                DasKaDamTimerState
                              >(
                                builder: (context, state) {
                                  bool isButtonEnabled =
                                      false; // Default state (disabled)

                                  if (state is DasKaDamTimerUpdated) {
                                    isButtonEnabled =
                                        state.seconds >=
                                        10; // Enable button if seconds >= 10
                                  } else {
                                    isButtonEnabled = false;
                                  }

                                  return BlocBuilder<
                                    BalanceUpdateCubit,
                                    BalanceUpdateState
                                  >(
                                    builder: (context, balancestate) {
                                      if (balancestate is BalanceLoaded) {
                                        // print(
                                        //     "Balance updated print button: ${balancestate.balance}");
                                        compareBalance = int.parse(
                                          balancestate.balance,
                                        );

                                        return GestureDetector(
                                          onTap:
                                              isButtonEnabled
                                                  ? () {
                                                    if (finalResult >
                                                        compareBalance) {
                                                      showLowBalanceDialog(
                                                        context,
                                                      );
                                                     
                                                      resetAllData1();
                                                    } else if (finalResult >
                                                            0 &&
                                                        finalResult <
                                                            compareBalance) {
                                                      printBetData(
                                                        isAdvArray,
                                                        advanceArray,
                                                      );
                                                    } else {
                                                      print(
                                                        "Please, place a bet...",
                                                      );
                                                    }
                                                  }
                                                  : () {},
                                          child: Container(
                                            width: is2688x1664?screenWidth * 0.08  : 100,
                                            height:  is2688x1664?screenWidth * 0.08  : 100,
                                            child: Image.asset(
                                              "assets/duskadam/colorprint.png",
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        );
                                      } else {
                                        return Container();
                                      }
                                    },
                                  );
                                },
                              ),
                              SizedBox(height: screenHeight * 0.04),
                              GestureDetector(
                                onTap: () {
                                  resetAllData1();
                                },
                                child: Container(
                                    width: is2688x1664?screenWidth * 0.08  : 100,
                                            height:  is2688x1664?screenWidth * 0.08  : 100,
                                  child: Image.asset(
                                    "assets/duskadam/redpage.png",
                                    fit: BoxFit.fill,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                  // is1024x768
                  //     ? Positioned(
                  //         bottom: screenHeight * 0.25,
                  //         right: screenWidth * 0.32,
                  //         child: Container(
                  //           height: screenWidth * 0.1,
                  //           width: screenWidth * 0.21,
                  //           // color: Colors.red,
                  //           child: Row(
                  //             mainAxisAlignment: MainAxisAlignment.center,
                  //             children: [
                  //               BlocBuilder<TimerCubit, TimerState>(
                  //                 builder: (context, state) {
                  //                   bool isButtonEnabled =
                  //                       false; // Default state (disabled)

                  //                   if (state is TimerUpdated) {
                  //                     isButtonEnabled = state.seconds >=
                  //                         10; // Enable button if seconds >= 10
                  //                   } else {
                  //                     isButtonEnabled = false;
                  //                   }

                  //                   return BlocListener<BalanceUpdateCubit,
                  //                           BalanceUpdateState>(
                  //                       listener: (context, state) {
                  //                         if (state is BalanceLoaded) {
                  //                           // ScaffoldMessenger.of(context)
                  //                           //     .showSnackBar(
                  //                           //   // SnackBar(
                  //                           //   //   content: Text(
                  //                           //   //       "This is a SnackBar message!"),
                  //                           //   //   duration: Duration(seconds: 2),
                  //                           //   // ),
                  //                           // );
                  //                         }
                  //                       },
                  //                       child: CustomButton(
                  //                         borderRadius: 16,
                  //                         btnwidth: screenWidth * 0.09,
                  //                         btnheight: screenHeight * 0.05,
                  //                         buttonText: "PRINT",
                  //                         onPressed: isButtonEnabled
                  //                             ? () {
                  //                                 // context.read()
                  //                                 if (finalResult > 0) {
                  //                                   printBetData(
                  //                                       isAdvArray, advanceArray);
                  //                                 } else {
                  //                                   print(
                  //                                       "Please, place a bet...");
                  //                                 }
                  //                               }
                  //                             : () {}, // Provide an empty function to satisfy VoidCallback
                  //                         fontSize: 12,
                  //                       ));
                  //                 },
                  //               ),
                  //               SizedBox(
                  //                 width: 5,
                  //               ),
                  //               CustomButton(
                  //                 borderRadius: 16,
                  //                 btnwidth: screenWidth * 0.09,
                  //                 btnheight: screenHeight * 0.05,
                  //                 buttonText: "RESET",
                  //                 onPressed: () {
                  //                   resetAllData1();
                  //                 },
                  //                 backgroundColor: Color(0xFFa93226),
                  //                 fontSize: 12,
                  //               ),
                  //             ],
                  //           ),
                  //         ))
                  //     : Positioned(
                  //         bottom: screenHeight * 0.25,
                  //         right: screenWidth * 0.33,
                  //         child: SizedBox(
                  //           height: screenWidth * 0.06,
                  //           width: screenWidth * 0.18,
                  //           // color: Colors.red,
                  //           child: Row(
                  //             children: [
                  //               BlocBuilder<TimerCubit, TimerState>(
                  //                 builder: (context, state) {
                  //                   bool isButtonEnabled =
                  //                       false; // Default state (disabled)

                  //                   if (state is TimerUpdated) {
                  //                     isButtonEnabled = state.seconds >=
                  //                         10; // Enable button if seconds >= 10
                  //                   } else {
                  //                     isButtonEnabled = false;
                  //                   }

                  //                   return BlocBuilder<BalanceUpdateCubit,
                  //                       BalanceUpdateState>(
                  //                     builder: (context, balancestate) {
                  //                       if (balancestate is BalanceLoaded) {
                  //                         // print(
                  //                         //     "Balance updated print button: ${balancestate.balance}");
                  //                         compareBalance =
                  //                             int.parse(balancestate.balance);

                  //                         return CustomButton(
                  //                           borderRadius: 16,
                  //                           btnwidth: screenWidth * 0.09,
                  //                           btnheight: screenHeight * 0.05,
                  //                           buttonText: "PRINT",
                  //                           onPressed: isButtonEnabled
                  //                               ? () {
                  //                                   if (finalResult >
                  //                                       compareBalance) {
                  //                                     ScaffoldMessenger.of(
                  //                                             context)
                  //                                         .showSnackBar(
                  //                                       SnackBar(
                  //                                         content: Text(
                  //                                             textAlign: TextAlign
                  //                                                 .center,
                  //                                             "Insufficient Balance.. $compareBalance"),
                  //                                         duration: Duration(
                  //                                             seconds: 2),
                  //                                       ),
                  //                                     );
                  //                                     resetAllData1();
                  //                                   } else if (finalResult > 0 &&
                  //                                       finalResult <
                  //                                           compareBalance) {
                  //                                     printBetData(isAdvArray,
                  //                                         advanceArray);
                  //                                   } else {
                  //                                     print(
                  //                                         "Please, place a bet...");
                  //                                   }
                  //                                 }
                  //                               : () {}, // Provide an empty function to satisfy VoidCallback
                  //                           fontSize: 12,
                  //                         );
                  //                       } else {
                  //                         return Container();
                  //                       }
                  //                     },
                  //                   );
                  //                 },
                  //               ),
                  //               SizedBox(
                  //                 width: 5,
                  //               ),
                  //               CustomButton(
                  //                 borderRadius: 16,
                  //                 btnwidth: screenWidth * 0.08,
                  //                 btnheight: screenHeight * 0.05,
                  //                 buttonText: "RESET",
                  //                 onPressed: () {
                  //                   resetAllData1();
                  //                 },
                  //                 backgroundColor: Color(0xFFa93226),
                  //                 fontSize: 13,
                  //               ),
                  //             ],
                  //           ),
                  //         )),
                  is1024x768
                      ? Positioned(
                        right: screenWidth * 0.29,
                        bottom: 50,
                        child: Image.asset(
                          "assets/duskadam/lottery.png",
                          width: screenWidth * 0.05,
                          height: screenHeight * 0.04,
                          fit: BoxFit.contain,
                        ),
                      )
                      : Positioned(
                        right: screenWidth * 0.26,
                        bottom: 50,
                        child: Image.asset(
                          "assets/duskadam/lottery.png",
                          width: screenWidth * 0.12,
                          height: screenHeight * 0.04,
                          fit: BoxFit.contain,
                        ),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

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
              .read<CountersaleNettotpayCubit>()
              .initializeCounterSaleNettoPaySocket(fromDate, toDate, 1);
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
                                fontSize: 16,
                                color: Color(0xFF00b700),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        countersale_netto_pay(
                          onClick: () {
                            context
                                .read<CountersaleNettotpayCubit>()
                                .initializeCounterSaleNettoPaySocket(
                                  fromDate,
                                  toDate,
                                  1,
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
                                .read<CountersaleNettotpayCubit>()
                                .initializeCounterSaleNettoPaySocket(
                                  currentDate,
                                  currentDate,
                                  1,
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
                              NetToPayPrint.netToPayPrintReceipt(
                                username,
                                fromDate,
                                toDate,
                                playPoint,
                                winAmount,
                                commission,
                                nettopay,
                                serverTime,
                                "10 Ka Dam",
                              );
                            } else {
                              counterSalePrintReceipt(
                                username,
                                fromDate,
                                toDate,
                                playPoint,
                                winAmount,
                                commission,
                                nettopay,
                                serverTime,
                                "10 Ka Dam",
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
                      CountersaleNettotpayCubit,
                      CountersaleNettotpayState
                    >(
                      builder: (context, state) {
                        if (state is CountersaleNettotpayStateUpdated) {
                          var data = state.data;
                          var totalUserBets = state.data[0]['totalUserBets'];

                          int listLength = totalUserBets.length;

                          try {
                            username = data[0]["username"];
                            playPoint = data[0]["playPoint"].toString();
                            winAmount = data[0]["totalWinAmount"].toString();
                            commission = data[0]["commission"].toString();
                            nettopay = data[0]["netToPay"].toString();
                          } catch (e) {
                            print(e);
                          }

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
                              AccountTable(),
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
                                        "Game Id : 10kaDum",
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
                                        "Win                  ${data[0]["totalWinAmount"].toString()}",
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
                                            "Commission     ${data[0]["commission"].toString()}",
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
                                            "Outstanding    ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString()) - double.parse(data[0]["commission"].toString())).toString()}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Color(0xFFFFFFFF),
                                            ),
                                          )
                                          : Text(
                                            "Outstanding    ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString())).toString()}",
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
        style: TextStyle(fontSize: fontsize, color: Colors.black),
      ),
    );
  }

  Widget circularImage({
    required PointerDownEventListener event,
    required String image,
    double? width,
    double? height,
    int? downRowindex,
    int? upRowSelectedIndex,
    int? coinTotal = 0,
    String? greenCoin,
    int placedText = 0,
    bool filter = false,
    bool isChecked = false,
  }) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Listener(
          onPointerDown: event,
          child: Image.asset(
            downRowSelectedIndex == downRowindex ? greenCoin ?? image : image,
            width: width,
            height: height,
            fit: BoxFit.cover,
          ),
        ),
        coinTotal! <= 0
            ? Container()
            : Text("$coinTotal", style: TextStyle(fontSize: 15.sp)),
        // isChecked
        //     ? Text(
        //         "",
        //         style: TextStyle(fontSize: 15.sp),
        //       )
        //     : Text(""),
      ],
    );
  }

  // Helper function to create a checkbox with color
}
