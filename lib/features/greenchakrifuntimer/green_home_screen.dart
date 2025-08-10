import 'dart:async';

import 'package:diamond/features/greenchakrifuntimer/constants/green_chakri_refresh.dart';
import 'package:diamond/features/greenchakrifuntimer/constants/green_wheel_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/green_chakri_claim_ticket_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/winamounthomepage/green_chakri_win_amount_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/winamounthomepage/green_chakri_win_amount_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/getandviewresultcubit/green_get_and_view_result_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenchakriWinner/green_winner_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenchakriWinner/green_winner_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greencounter_sale_nettotpay_cubit/green_countersale_nettotpay_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenlast10data/green_last10_data_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenlast10data/green_last10_data_state.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/timercubit/green_timer_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/greenwidgets/cancel_ticket_dialog.dart';
import 'package:diamond/features/greenchakrifuntimer/greenwidgets/green_account_popup.dart';
import 'package:diamond/features/greenchakrifuntimer/greenwidgets/green_result_dialog.dart';
import 'package:diamond/features/greenchakrifuntimer/playsound/sound_manager.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_state.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';
import 'package:rive/rive.dart' as rive;

class GreenHomeScreen extends StatefulWidget {
  const GreenHomeScreen({super.key});

  @override
  State<GreenHomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<GreenHomeScreen>
    with SingleTickerProviderStateMixin {
  late bool _showFirstFrame = true;

  TextEditingController _barcodeController = TextEditingController();

  String currentSelectedIndex = "";
  int currentSelectedChipNumber = 0;
  void onChipTap(String s, int? value) {
    currentSelectedIndex = s;
    currentSelectedChipNumber = value!;

    SoundManager.playCoin();
  }

  int greenImage0 = 0;
  int greenImage1 = 0;
  int greenImage2 = 0;
  int greenImage3 = 0;
  int greenImage4 = 0;
  int greenImage5 = 0;
  int greenImage6 = 0;
  int greenImage7 = 0;
  int greenImage8 = 0;
  int greenImage9 = 0;
  int totalGreenImage = 0;

  Map<String, dynamic> betData = {
    "bet0": 0,
    "bet1": 0,
    "bet2": 0,
    "bet3": 0,
    "bet4": 0,
    "bet5": 0,
    "bet6": 0,
    "bet7": 0,
    "bet8": 0,
    "bet9": 0,
    "gameId": 2,
  };

  void placeBet() {
    betData = {
      "bet0": greenImage0,
      "bet1": greenImage1,
      "bet2": greenImage2,
      "bet3": greenImage3,
      "bet4": greenImage4,
      "bet5": greenImage5,
      "bet6": greenImage6,
      "bet7": greenImage7,
      "bet8": greenImage8,
      "bet9": greenImage9,
      "gameId": 5,
    };

    context.read<AuthCubit>().emitConfirmBet(betData);
    clearAllData();
  }

  clearcurrentSelectedChipNumber() {
    setState(() {
      currentSelectedChipNumber = 0;
      currentSelectedIndex = "";
    });
  }

  clearAllData1() {
    currentSelectedIndex = "";
    currentSelectedChipNumber = 0;
    greenImage0 = 0;
    greenImage1 = 0;
    greenImage2 = 0;
    greenImage3 = 0;
    greenImage4 = 0;
    greenImage5 = 0;
    greenImage6 = 0;
    greenImage7 = 0;
    greenImage8 = 0;
    greenImage9 = 0;
    totalGreenImage = 0;
  }

  clearAllData() {
    setState(() {
      greenImage0 = 0;
      greenImage1 = 0;
      greenImage2 = 0;
      greenImage3 = 0;
      greenImage4 = 0;
      greenImage5 = 0;
      greenImage6 = 0;
      greenImage7 = 0;
      greenImage8 = 0;
      greenImage9 = 0;
      totalGreenImage = 0;
    });
  }

  countFinalResult() {
    try {
      setState(() {
        totalGreenImage =
            (greenImage1 +
                greenImage0 +
                greenImage2 +
                greenImage3 +
                greenImage4 +
                greenImage5 +
                greenImage6 +
                greenImage7 +
                greenImage8 +
                greenImage9);

        if (totalGreenImage < 0) {
          setState(() {
            totalGreenImage = 0;
          });
        }
      });
    } catch (e) {
      print("Error in countFinalResult()");
    }
  }

  late AnimationController _popOutcontroller;
  late Animation<double> _popOutanimation;

  popOutImageAnimation() {
    // Animation Controller with duration
    _popOutcontroller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800), // Shorter time for a snappy effect
    );

    // Tween from 0 to 1.2 then settle to 1.0
    _popOutanimation = Tween<double>(begin: 0.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _popOutcontroller,
        curve: Curves.elasticOut, // Gives the pop effect
      ),
    );

    // Start the animation
  }

  String outerStateValue = "";

  String winnerImage = "";

  late rive.RiveAnimationController _controller;
  late rive.RiveAnimationController _innerController;
  late rive.RiveAnimationController _bulbController;

  String currentAnimation = ""; // Default animation name
  String innerAnimation = ""; // Default inner animation name

  void playAnimation(String animationName, String innerAnim) {
    SoundManager.playSound();
    setState(() {
      _controller.isActive = false; // Stop current animation
      _controller = rive.SimpleAnimation(
        animationName,
        autoplay: true,
      ); // Start new animation

      _innerController.isActive = false;
      _innerController = rive.SimpleAnimation(innerAnim, autoplay: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _innerController.dispose();
    SoundManager.stopAllSounds();
    super.dispose();
  }

  String showImageValue = '1';
  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().getLast10ResultGreen();
    context.read<GreenWinnerCubit>().initializegreenWinnerSocket();
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    popOutImageAnimation();
    // initializeControllers(outerStateValue);
    currentAnimation = GreenWheelState.outerWheelState;
    showImageValue = GreenWheelState.wheelXValueState;
    // print("================== showimagevalue  = $showImageValue");

    _controller = rive.SimpleAnimation("$currentAnimation", autoplay: true);
    _innerController = rive.SimpleAnimation(innerAnimation, autoplay: true);
    _bulbController = rive.SimpleAnimation("blub", autoplay: true);

    Timer.periodic(Duration(milliseconds: 800), (timer) {
      if (mounted) {
        setState(() {
          _showFirstFrame = !_showFirstFrame;
        });
      } else {
        timer.cancel();
      }
    });


    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
       
      });
      if (!GreenChakriRefresh.hasGreenWheelNavigated) {
        GreenChakriRefresh.hasGreenWheelNavigated = true;

        Future.delayed(Duration(milliseconds: 2000), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => GreenHomeScreen(),
            ),
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            double screenwidth = constraints.maxWidth;
            double screenheight = constraints.maxHeight;
            bool isSmallScreen = screenwidth < 1024 && screenheight < 768;
            bool is360x640 = screenwidth <= 640 && screenheight >= 336;

            // print(
            //     "is360*460    - $is360x640         $screenwidth   $screenheight");
            return Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: screenwidth,
                  height: screenheight,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage("assets/homepage/homebg/bg.png"),
                    ),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 0,
                  right: 0,
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: screenwidth * 0.05),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: screenwidth * 0.1,
                            child: Image.asset(
                              "assets/green_game/USER.png",
                              width: screenwidth * 0.12,
                            ),
                          ),
                          Text(
                            "$globalusername",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                      // Spacer(),
                      SizedBox(width: screenwidth * 0.12),
                      // Image.asset("assets/green_game/rive/frame1.png"),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedSwitcher(
                            duration: Duration(milliseconds: 1000),
                            child:
                                _showFirstFrame
                                    ? Center(
                                      child: DottedBorder(
                                        borderType:
                                            BorderType
                                                .RRect, // Rounded rectangle
                                        radius: Radius.circular(
                                          12,
                                        ), // Corner radius
                                        dashPattern: [
                                          6,
                                          3,
                                        ], // Dash length and gap
                                        strokeWidth:
                                            2, // Thickness of the border
                                        color:
                                            Colors.amberAccent, // Border color
                                        child: Container(
                                          width: screenwidth * 0.46,
                                          height: screenheight * 0.09,
                                          alignment: Alignment.center,
                                          // child: Text("Dashed Border"),
                                        ),
                                      ),
                                    )
                                    : Center(
                                      child: DottedBorder(
                                        borderType:
                                            BorderType
                                                .RRect, // Rounded rectangle
                                        radius: Radius.circular(
                                          12,
                                        ), // Corner radius
                                        dashPattern: [
                                          6,
                                          3,
                                        ], // Dash length and gap
                                        strokeWidth:
                                            2, // Thickness of the border
                                        color: Colors.red, // Border color
                                        child: Container(
                                          width: screenwidth * 0.46,
                                          height: screenheight * 0.09,
                                          alignment: Alignment.center,
                                          // child: Text("Dashed Border"),
                                        ),
                                      ),
                                    ),
                          ),
                          Image.asset(
                            width: screenwidth * 0.45,
                            "assets/green_game/rive/funtargetname.png",
                          ),
                        ],
                      ),
                      Spacer(),
                      IconButton(
                        onPressed: () {
                          String newSelectedDate = DateFormat(
                            'yyyy-MM-dd',
                          ).format(DateTime.now());

                          context
                              .read<GreenGetAndViewResultCubit>()
                              .initializeGetResultsSocket(newSelectedDate, 5);
                          infoDialogBox(context, screenwidth, screenheight,5);
                        },
                        icon: Icon(Icons.info, color: Colors.amber),
                      ),
                      SizedBox(width: screenwidth * 0.02),
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Image.asset(
                          "assets/green_game/cross.png",
                          width: screenwidth * 0.03,
                        ),
                      ),
                    ],
                  ),
                ),
                BlocBuilder<GreenTimerCubit, GreenTimerState>(
                  builder: (context, timerState) {
                    if (timerState is GreenTimerUpdated) {
                      return BlocBuilder<GreenWinnerCubit, GreenWinnerState>(
                        builder: (context, state) {
                          if (state is GreenWinnerUpdated) {
                            if (timerState.seconds == 1) {
                              String winnerValue = state.winner;
                              if (winnerValue == "10") {
                                winnerValue = "0";
                              }
                              GreenWheelState.outerWheelState =
                                  "IDEL ${winnerValue}";
                              // WheelState.wheelXValueState = state.xvalue;
                              GreenWheelState.wheelXValueState = state.xvalue;
                              showImageValue = state.xvalue;

                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                playAnimation("NUM ${winnerValue}", "COIN1");

                                _popOutcontroller.forward(from: 0.0);

                                // _popOutcontroller.reset();
                              });
                            }
                            if (timerState.seconds == 54) {
                              context.read<AuthCubit>().getLast10ResultGreen();
                            }

                            if (timerState.seconds <= 54 &&
                                timerState.seconds > 3) {
                              return Stack(
                                alignment: Alignment.center,
                                children: [
                                  is360x640
                                      ? Container(
                                        width: screenwidth * 0.91,
                                        height: screenheight * 0.91,
                                        child: rive.RiveAnimation.asset(
                                          'assets/green_game/rive/wheel.riv',
                                          controllers: [
                                            _controller,
                                            _innerController,
                                            _bulbController,
                                          ],
                                          fit: BoxFit.contain,
                                        ),
                                      )
                                      : Container(
                                        width: screenwidth * 0.7,
                                        height: screenheight * 0.7,
                                        child: rive.RiveAnimation.asset(
                                          'assets/green_game/rive/wheel.riv',
                                          controllers: [
                                            _controller,
                                            _innerController,
                                            _bulbController,
                                          ],
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                  // ((int.tryParse(state.xvalue.toString()) ??
                                  //             1) <
                                  //         2)
                                  //     ? Container()
                                  //     :
                                  // Positioned(
                                  //         bottom: screenheight * 0.285,
                                  //         child: Container(
                                  //           width: screenwidth * 0.18,
                                  //           height: screenheight * 0.18,
                                  //           decoration: BoxDecoration(
                                  //               color: Colors.black,
                                  //               shape: BoxShape.circle),
                                  //           child: AnimatedBuilder(
                                  //             animation: _popOutanimation,
                                  //             builder: (context, child) {
                                  //               return Transform.scale(
                                  //                 scale: _popOutanimation.value
                                  //                     .clamp(0.0,
                                  //                         0.7), // Keep it within range
                                  //                 child: child,
                                  //               );
                                  //             },
                                  //             child: Image.asset(
                                  //               "assets/homepage/winner/${state.xvalue}.png",
                                  //               fit: BoxFit.contain,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       )
                                ],
                              );
                            } else {
                              return Stack(
                                alignment: Alignment.center,
                                children: [
                                  is360x640
                                      ? Container(
                                        width: screenwidth * 0.91,
                                        height: screenheight * 0.91,
                                        child: rive.RiveAnimation.asset(
                                          'assets/green_game/rive/wheel.riv',
                                          controllers: [
                                            _controller,
                                            _innerController,
                                            _bulbController,
                                          ],
                                          fit: BoxFit.contain,
                                        ),
                                      )
                                      : Container(
                                        width: screenwidth * 0.7,
                                        height: screenheight * 0.7,
                                        child: rive.RiveAnimation.asset(
                                          'assets/green_game/rive/wheel.riv',
                                          controllers: [
                                            _controller,
                                            _innerController,
                                            _bulbController,
                                          ],
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                  // Positioned(
                                  //   bottom: screenheight * 0.285,
                                  //   child: Container(
                                  //     width: screenwidth * 0.18,
                                  //     height: screenheight * 0.18,
                                  //     decoration: BoxDecoration(
                                  //         color: Colors.black,
                                  //         shape: BoxShape.circle),
                                  //     // child: AnimatedBuilder(
                                  //     //   animation: _popOutanimation,
                                  //     //   builder: (context, child) {
                                  //     //     return Transform.scale(
                                  //     //       scale: _popOutanimation.value.clamp(
                                  //     //           0.0, 0.7), // Keep it within range
                                  //     //       child: child,
                                  //     //     );
                                  //     //   },
                                  //     //   child: Image.asset(
                                  //     //     "assets/homepage/winner/2.png",
                                  //     //     fit: BoxFit.contain,
                                  //     //   ),
                                  //     // ),
                                  //   ),
                                  // )
                                ],
                              );
                            }
                          }
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              is360x640
                                  ? Container(
                                    width: screenwidth * 0.91,
                                    height: screenheight * 0.91,
                                    child: rive.RiveAnimation.asset(
                                      'assets/green_game/rive/wheel.riv',
                                      controllers: [
                                        _controller,
                                        _innerController,
                                        _bulbController,
                                      ],
                                      fit: BoxFit.contain,
                                    ),
                                  )
                                  : Container(
                                    width: screenwidth * 0.7,
                                    height: screenheight * 0.7,
                                    child: rive.RiveAnimation.asset(
                                      'assets/green_game/rive/wheel.riv',
                                      controllers: [
                                        _controller,
                                        _innerController,
                                        _bulbController,
                                      ],
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                            ],
                          );
                        },
                      );
                    }
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        is360x640
                            ? Container(
                              width: screenwidth * 0.91,
                              height: screenheight * 0.91,
                              child: rive.RiveAnimation.asset(
                                'assets/green_game/rive/wheel.riv',
                                controllers: [
                                  _controller,
                                  _innerController,
                                  _bulbController,
                                ],
                                fit: BoxFit.contain,
                              ),
                            )
                            : Container(
                              width: screenwidth * 0.7,
                              height: screenheight * 0.7,
                              child: rive.RiveAnimation.asset(
                                'assets/green_game/rive/wheel.riv',
                                controllers: [
                                  _controller,
                                  _innerController,
                                  _bulbController,
                                ],
                                fit: BoxFit.contain,
                              ),
                            ),
                      ],
                    );
                  },
                ),
                Positioned(
                  top: screenheight * 0.386,
                  left: screenwidth * 0.405,
                  child: BlocBuilder<GreenTimerCubit, GreenTimerState>(
                    builder: (context, timerstate) {
                      if (timerstate is GreenTimerUpdated) {
                        if (timerstate.seconds < 54 && timerstate.seconds > 3) {
                          return BlocBuilder<
                            GreenWinnerCubit,
                            GreenWinnerState
                          >(
                            builder: (context, state) {
                              if (state is GreenWinnerUpdated) {
                                return ((int.tryParse(
                                              state.xvalue.toString(),
                                            ) ??
                                            1) <
                                        2)
                                    ? Container()
                                    : Container(
                                      width: screenwidth * 0.19,
                                      height: screenheight * 0.18,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        shape: BoxShape.circle,
                                      ),
                                      child: AnimatedBuilder(
                                        animation: _popOutanimation,
                                        builder: (context, child) {
                                          return Transform.scale(
                                            scale: _popOutanimation.value.clamp(
                                              0.0,
                                              0.7,
                                            ), // Keep it within range
                                            child: child,
                                          );
                                        },
                                        child: Image.asset(
                                          "assets/homepage/winner/${state.xvalue}.png",
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    );
                              }
                              return Container();
                            },
                          );
                        }
                        return Container();
                      }
                      return Container();
                    },
                  ),
                ),
                Positioned(
                  bottom: screenheight * 0.2,
                  left: screenwidth * 0.001,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BlocBuilder<BalanceUpdateCubit, BalanceUpdateState>(
                        builder: (context, state) {
                          if (state is BalanceLoaded) {
                            return balanceTotalBetWinning(
                              screenwidth,
                              "${state.balance}",
                              "BALANCE",
                              is360x640,
                            );
                          }
                          return balanceTotalBetWinning(
                            screenwidth,
                            "",
                            "BALANCE",
                            is360x640,
                          );
                        },
                      ),
                      SizedBox(width: 5),
                      balanceTotalBetWinning(
                        screenwidth,
                        "$totalGreenImage",
                        "TOTAL BET",
                        is360x640,
                      ),
                      SizedBox(width: 5),
                      BlocBuilder<
                        GreenChakriWinAmountCubit,
                        GreenChakriWinAmountState
                      >(
                        builder: (context, state) {
                          if (state is GreenChakriWinAmountStateLoaded) {
                            return balanceTotalBetWinning(
                              screenwidth,
                              "${state.winAmount}",
                              "WINNING",
                              is360x640,
                            );
                          }
                          if (state is GreenChakriResetWinAmountLoaded) {
                            return balanceTotalBetWinning(
                              screenwidth,
                              "0",
                              "WINNING",
                              is360x640,
                            );
                          }
                          return balanceTotalBetWinning(
                            screenwidth,
                            "0",
                            "WINNING",
                            is360x640,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: screenheight * 0.2,
                  right: screenwidth * 0.01,
                  child: Row(
                    children: [
                      BlocBuilder<GreenTimerCubit, GreenTimerState>(
                        builder: (context, timerState) {
                          if (timerState is GreenTimerUpdated) {
                            if (timerState.seconds <= 114 &&
                                timerState.seconds >= 90) {
                              return BlocBuilder<
                                GreenWinnerCubit,
                                GreenWinnerState
                              >(
                                builder: (context, state) {
                                  if (state is GreenWinnerUpdated) {
                                    String winners = state.winner;
                                    if (winners == "10") {
                                      winners = "0";
                                    }
                                    return Container(
                                      width: screenwidth * 0.1,
                                      child: Image.asset(
                                        "assets/green_game/lastwin/${winners}.png",
                                        width: screenwidth * 0.12,
                                      ),
                                    );
                                  }
                                  return Container();
                                },
                              );
                            }
                          }
                          return Container();
                        },
                      ),
                      SizedBox(width: screenwidth * 0.1),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: screenwidth * 0.1,
                            child: Image.asset(
                              "assets/green_game/timer.png",
                              width: screenwidth * 0.12,
                            ),
                          ),
                          BlocBuilder<GreenTimerCubit, GreenTimerState>(
                            builder: (context, state) {
                              if (state is GreenTimerUpdated) {
                                if (state.seconds >= 2 &&
                                    state.seconds <= 113) {
                                  SoundManager.playTimer();
                                }
                                return Text(
                                  state.seconds.toString(),
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.sp,
                                    fontFamily: 'Sagona Book',
                                  ),
                                );
                              }
                              return Text(
                                "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.sp,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: screenheight * 0.4,
                  right: 0,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: screenwidth * 0.26,
                        height: screenheight * 0.12,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.yellow),
                        ),
                      ),
                      Text(
                        "For Amusement Only. Your Minimum\n Bet 10 And The Maximum Bet 50000",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                          color: Colors.white,
                          fontFamily: 'Sagona Book',
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  bottom: screenheight * 0.3,
                  right: 0,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BlocBuilder<GreenLast10DataCubit, GreenLast10DataState>(
                        builder: (context, state) {
                          if (state is GreenLast10dataCubitStateDataLoaded) {
                            final List<Map<String, dynamic>> data =
                                List<Map<String, dynamic>>.from(
                                  state.data["data"],
                                );

                            return Container(
                              width: screenwidth * 0.28,
                              child: Row(
                                children:
                                    data.map<Widget>((item) {
                                      // Explicitly define <Widget>
                                      return is360x640
                                          ? Column(
                                            children: [
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    width: screenwidth * 0.028,
                                                    height: 20,
                                                    // color: Color(0xFF920001),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 0.3,
                                                      ),
                                                    ),
                                                    child: Image.asset(
                                                      fit: BoxFit.cover,
                                                      "assets/green_game/btn.png",
                                                      width: screenwidth * 0.1,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${item["winner"]}",
                                                    style: TextStyle(
                                                      // fontFamily: 'Sagona Book',
                                                      fontFamily: 'Sagona Book',
                                                      color: Colors.white,
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    width: screenwidth * 0.028,
                                                    height: 20,
                                                    // color: Color(0xFF920001),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 0.3,
                                                      ),
                                                    ),
                                                    child: Image.asset(
                                                      fit: BoxFit.cover,
                                                      "assets/green_game/btn.png",
                                                      width: screenwidth * 0.1,
                                                    ),
                                                  ),
                                                  item["xValue"] > 1
                                                      ? Image.asset(
                                                        width:
                                                            screenwidth * 0.02,
                                                        "assets/homepage/winner/${item['xValue']}.png",
                                                      )
                                                      : Text(
                                                        "N",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                ],
                                              ),
                                            ],
                                          )
                                          : Column(
                                            children: [
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    width: screenwidth * 0.028,
                                                    height: 40,
                                                    // color: Color(0xFF920001),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 0.3,
                                                      ),
                                                    ),
                                                    child: Image.asset(
                                                      fit: BoxFit.cover,
                                                      "assets/green_game/btn.png",
                                                      width: screenwidth * 0.1,
                                                    ),
                                                  ),
                                                  Text(
                                                    "${item["winner"]}",
                                                    style: TextStyle(
                                                      // fontFamily: 'Sagona Book',
                                                      fontFamily: 'Sagona Book',
                                                      color: Colors.white,
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    width: screenwidth * 0.028,
                                                    height: 40,
                                                    // color: Color(0xFF920001),
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                        color: Colors.white,
                                                        width: 0.3,
                                                      ),
                                                    ),
                                                    child: Image.asset(
                                                      fit: BoxFit.cover,
                                                      "assets/green_game/btn.png",
                                                      width: screenwidth * 0.1,
                                                    ),
                                                  ),
                                                  item["xValue"] > 1
                                                      ? Image.asset(
                                                        width:
                                                            screenwidth * 0.02,
                                                        "assets/homepage/winner/${item['xValue']}.png",
                                                      )
                                                      : Text(
                                                        "N",
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 16.sp,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                        ),
                                                      ),
                                                ],
                                              ),
                                            ],
                                          );
                                    }).toList(), // Ensure .toList() is present
                              ),
                            );
                          } else {
                            return CircularProgressIndicator();
                          }
                        },
                      ),
                    ],
                  ),
                ),
                is360x640
                    ? Positioned(
                      bottom: screenheight * 0.15,
                      right: screenwidth * 0.001,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // playAnimation("NUM 1", "2x");
                              placeBet(); //
                            },
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "BET",
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              SoundManager.playClear();
                              clearAllData();
                            },
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "CLEAR",
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {},
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "BARCODE",
                            ),
                          ),
                        ],
                      ),
                    )
                    : Positioned(
                      bottom: screenheight * 0.2,
                      right: screenwidth * 0.001,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              // playAnimation("NUM 1", "2x");
                              placeBet(); //
                            },
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "BET",
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {
                              SoundManager.playClear();
                              clearAllData();
                            },
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "CLEAR",
                            ),
                          ),
                          SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {},
                            child: buttonWidget(
                              screenwidth,
                              screenheight,
                              "BARCODE",
                            ),
                          ),
                        ],
                      ),
                    ),
                Positioned(
                  bottom: 2,
                  left: 0,
                  right: 0,
                  child: Row(
                    children: [
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage1 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage1 > 0) {
                                greenImage1 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage1 <= 0) {
                                greenImage1 = 0;
                              }
                            });
                          }
                        },
                        greenImage1,
                        screenwidth,
                        screenheight,
                        "1",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage2 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage2 > 0) {
                                greenImage2 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage2 <= 0) {
                                greenImage2 = 0;
                              }
                            });
                          }
                        },
                        greenImage2,
                        screenwidth,
                        screenheight,
                        "2",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage3 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage3 > 0) {
                                greenImage3 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage3 <= 0) {
                                greenImage3 = 0;
                              }
                            });
                          }
                        },
                        greenImage3,
                        screenwidth,
                        screenheight,
                        "3",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage4 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage4 > 0) {
                                greenImage4 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage4 <= 0) {
                                greenImage4 = 0;
                              }
                            });
                          }
                        },
                        greenImage4,
                        screenwidth,
                        screenheight,
                        "4",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage5 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage5 > 0) {
                                greenImage5 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage5 <= 0) {
                                greenImage5 = 0;
                              }
                            });
                          }
                        },
                        greenImage5,
                        screenwidth,
                        screenheight,
                        "5",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage6 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage6 > 0) {
                                greenImage6 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage6 <= 0) {
                                greenImage6 = 0;
                              }
                            });
                          }
                        },
                        greenImage6,
                        screenwidth,
                        screenheight,
                        "6",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage7 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage7 > 0) {
                                greenImage7 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage7 <= 0) {
                                greenImage7 = 0;
                              }
                            });
                          }
                        },
                        greenImage7,
                        screenwidth,
                        screenheight,
                        "7",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage8 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage8 > 0) {
                                greenImage8 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage8 <= 0) {
                                greenImage8 = 0;
                              }
                            });
                          }
                        },
                        greenImage8,
                        screenwidth,
                        screenheight,
                        "8",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage9 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage9 > 0) {
                                greenImage9 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage9 <= 0) {
                                greenImage9 = 0;
                              }
                            });
                          }
                        },
                        greenImage9,
                        screenwidth,
                        screenheight,
                        "9",
                      ),
                      greenCircle(
                        (PointerDownEvent event) {
                          SoundManager.playCoin();

                          if (event.buttons == kPrimaryMouseButton) {
                            setState(() {
                              greenImage0 += currentSelectedChipNumber;
                              countFinalResult();
                            });
                          } else if (event.buttons == kSecondaryMouseButton) {
                            setState(() {
                              if (greenImage0 > 0) {
                                greenImage0 -= currentSelectedChipNumber;
                                countFinalResult();
                              }
                              if (greenImage0 <= 0) {
                                greenImage0 = 0;
                              }
                            });
                          }
                        },
                        greenImage0,
                        screenwidth,
                        screenheight,
                        "0",
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 0,
                  top: screenheight * 0.16,
                  child: Container(
                    height: screenheight * 0.3,
                    child: BlocBuilder<GreenTimerCubit, GreenTimerState>(
                      builder: (context, state) {
                        if (state is GreenTimerUpdated) {
                          if (state.seconds < 11) {
                            clearAllData1();
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: screenwidth * 0.3,
                                  height: screenheight * 0.1,
                                  // color: Colors.amber,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip1",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip10",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip25",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: screenwidth * 0.3,
                                  height: screenheight * 0.1,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip50",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip100",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip500",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: screenwidth * 0.3,
                                  height: screenheight * 0.1,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip1000",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: null,
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "chip5000",
                                          currentSelectedIndex,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          clearcurrentSelectedChipNumber();
                                          setState(() {});
                                        },
                                        child: chipImage(
                                          screenwidth,
                                          screenheight,
                                          "bin",
                                          "",
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }
                        }
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: screenwidth * 0.3,
                              height: screenheight * 0.1,
                              // color: Colors.amber,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () => onChipTap("chip1", 1),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip1",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onChipTap("chip10", 10),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip10",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onChipTap("chip25", 25),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip25",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: screenwidth * 0.3,
                              height: screenheight * 0.1,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () => onChipTap("chip50", 50),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip50",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onChipTap("chip100", 100),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip100",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onChipTap("chip500", 500),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip500",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: screenwidth * 0.3,
                              height: screenheight * 0.1,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  GestureDetector(
                                    onTap: () => onChipTap("chip1000", 1000),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip1000",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => onChipTap("chip5000", 5000),
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "chip5000",
                                      currentSelectedIndex,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      SoundManager.playClear();
                                      clearcurrentSelectedChipNumber();
                                      setState(() {});
                                    },
                                    child: chipImage(
                                      screenwidth,
                                      screenheight,
                                      "bin",
                                      "",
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
              ],
            );
          },
        ),
      ),
    );
  }

  Widget buttonWidget(double screenwidth, double screenheight, String text) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: screenwidth * 0.07,
          height: screenheight * 0.04,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Color(0xFF990505),
          ),
          // child: Image.asset(
          //   "assets/green_game/btn.png",
          //   width: screenwidth * 0.1,
          // ),
        ),
        text != "BARCODE"
            ? Text(
              "$text",
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            )
            : SizedBox(
              width: MediaQuery.of(context).size.width * 0.1,
              child: TextFormField(
                // focusNode: _usernameFocusNode,
                onFieldSubmitted: (value) {
                  context.read<BalanceUpdateCubit>().initializeBalanceSocket();

                  context
                      .read<GreenChakriClaimTicketCubit>()
                      .initializeClaimTicketSocket(
                        context,
                        _barcodeController.text,
                        screenwidth,
                        screenheight,
                        "Fun Timer",
                        5,
                      );

                  setState(() {
                    _barcodeController.text = "";
                  });
                },
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.normal,
                  color: Colors.white,
                ),
                controller: _barcodeController,
                decoration: _inputDecoration('BARCODE'),
                validator: (value) => value!.isEmpty ? 'Enter barcode' : null,
              ),
            ),
      ],
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 12.sp,
      ),
      border: InputBorder.none,
      // filled: true,
      // // fillColor: const Color(0xFFF5FCF9),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12.0),
    );
  }

  void infoDialogBox(
    BuildContext context,
    double screenwidth,
    double screenheight,
    int gameid
  ) async {
    return showDialog(
      context: context,
      builder: (context) {
        int tabvalue = 1; // This value should be updated dynamically

        return StatefulBuilder(
          // Wrap with StatefulBuilder
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.blue[400]!),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              content: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Container(
                  width: screenwidth,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    setState(() {
                                      // Update state inside StatefulBuilder
                                      tabvalue = 1;
                                      String currentDate = DateFormat(
                                        'yyyy-MM-dd',
                                      ).format(DateTime.now());

                                      context
                                          .read<
                                            GreenCountersaleNettotpayCubit
                                          >()
                                          .initializeCounterSaleNettoPaySocket(
                                            currentDate,
                                            currentDate,
                                            5,
                                          );

                                      greenshowAccountPopup(
                                        context,
                                        screenwidth,
                                        screenheight,
                                      );
                                    });
                                  },
                                  child: Text("Account"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    tabvalue = 2;
                                    context
                                        .read<AuthCubit>()
                                        .getLastGreen10Bets(
                                          context,
                                          screenwidth,
                                          screenheight,
                                          5,
                                          "Fun Timer",
                                        );
                                  },
                                  child: Text("Reprint"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    tabvalue = 3;
                                    context
                                        .read<AuthCubit>()
                                        .getCurrentDrawTickets(5);

                                    greencancelDialog(
                                      context,
                                      screenwidth,
                                      screenheight,
                                      () {
                                        context
                                            .read<BalanceUpdateCubit>()
                                            .initializeBalanceSocket();
                                      },
                                    );
                                  },
                                  child: Text("Cancel Ticket"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    tabvalue = 4;
                                    String newSelectedDate = DateFormat(
                                      'yyyy-MM-dd',
                                    ).format(DateTime.now());

                                    context
                                        .read<GreenGetAndViewResultCubit>()
                                        .initializeGetResultsSocket(
                                          newSelectedDate,
                                          5,
                                        );
                                  },
                                  child: Text("Result"),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<AuthCubit>().getLast10ResultGreen();
                              Navigator.of(context).pop();
                            },
                            child: Image.asset(
                              "assets/green_game/cross.png",
                              width: screenwidth * 0.03,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenheight * 0.04),

                      // if(tabvalue == 4)
                      GreenResultDialog(gameid: 5),
                      // else if(tabvalue == 2)
                    ],
                  ),
                ),
              ),
              elevation: 0,
            );
          },
        );
      },
    ).then((_) {
      initState();
    });
  }

  Widget balanceTotalBetWinning(
    double screenwidth,
    String number,
    String text,
    bool is360x640,
  ) {
    return is360x640
        ? Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(
              "assets/green_game/balance.png",
              width: screenwidth * 0.1,
            ),
            Text(
              number,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 12.sp,
                fontFamily: 'Sagona Book',
              ),
            ),
            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Text(
                textAlign: TextAlign.center,
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12.sp,
                  fontFamily: 'Sagona Book',
                ),
              ),
            ),
          ],
        )
        : Stack(
          alignment: Alignment.topCenter,
          children: [
            Image.asset(
              "assets/green_game/balance.png",
              width: screenwidth * 0.12,
            ),
            Text(
              number,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 14.sp,
                fontFamily: 'Sagona Book',
              ),
            ),
            Positioned(
              bottom: 5,
              left: 0,
              right: 0,
              child: Text(
                textAlign: TextAlign.center,
                text,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontFamily: 'Sagona Book',
                ),
              ),
            ),
          ],
        );
  }

  Widget chipImage(
    double screenwidth,
    double screenheight,
    String text,
    String currentSelectedIndex,
  ) {
    return Container(
      width: screenwidth * 0.07,
      height: screenheight * 0.07,
      padding: EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: currentSelectedIndex == text ? Colors.white : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Image.asset(
        "assets/green_game/chips/$text.png",
        width:
            currentSelectedIndex == text
                ? screenwidth * 0.045
                : screenwidth * 0.04,
      ),
    );
  }

  double _blurRadius = 0; // Start with no glow
  bool _isGlowing = false; // Start without glow

  void _startBlinking() {
    Future.delayed(const Duration(milliseconds: 100), () {
      _isGlowing = !_isGlowing;
      _startBlinking(); // Recursive call for continuous animation
    });
  }

  Widget greenCircle(
    PointerDownEventListener event,
    int? coinTotal,
    double screenwidth,
    double screenheight,
    String text,
  ) {
    bool is360x640 = screenwidth <= 640 && screenheight >= 336;
    return BlocBuilder<GreenTimerCubit, GreenTimerState>(
      builder: (context, timerState) {
        if (timerState is GreenTimerUpdated) {
          if (timerState.seconds < 11) {
            coinTotal = 0;
          }
          if (timerState.seconds < 113 && timerState.seconds > 90) {
            return BlocBuilder<GreenWinnerCubit, GreenWinnerState>(
              builder: (context, dkdstate) {
                if (dkdstate is GreenWinnerUpdated) {
                  if (dkdstate.winner.toString() == text) {
                    _startBlinking();
                    return Listener(
                      onPointerDown: event,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin:
                                  _isGlowing
                                      ? 0
                                      : 15, // Fade between 0 and 15 blur radius
                              end: _isGlowing ? 6 : 0,
                            ),
                            duration: const Duration(milliseconds: 500),
                            builder: (context, blurValue, child) {
                              return Container(
                                // padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.yellow, // Smooth fade
                                      blurRadius: blurValue,
                                      spreadRadius:
                                          blurValue /
                                          2, // Adjust spread dynamically
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  "assets/homepage/green_circle.png",
                                  width: screenwidth * 0.1,
                                ),
                              );
                            },
                          ),
                          Positioned(
                            top: is360x640 ? 3 : 13,
                            child: Text(
                              "$text",
                              style: TextStyle(
                                fontFamily: 'Sagona Book',
                                fontSize: 21.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            child:
                                coinTotal! <= 0
                                    ? Container()
                                    : Text(
                                      "$coinTotal",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Sagona Book',
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Listener(
                      onPointerDown: event,
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          Image.asset(
                            "assets/homepage/green_circle.png",
                            width: screenwidth * 0.1,
                          ),
                          Positioned(
                            top: is360x640 ? 3 : 13,
                            child: Text(
                              "$text",
                              style: TextStyle(
                                fontFamily: 'Sagona Book',
                                fontSize: 21.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            child:
                                coinTotal! <= 0
                                    ? Container()
                                    : Text(
                                      "$coinTotal",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: 'Sagona Book',
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                          ),
                        ],
                      ),
                    );
                  }
                }
                return Listener(
                  onPointerDown: event,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Image.asset(
                        "assets/homepage/green_circle.png",
                        width: screenwidth * 0.1,
                      ),
                      Positioned(
                        top: is360x640 ? 3 : 13,
                        child: Text(
                          "$text",
                          style: TextStyle(
                            fontFamily: 'Sagona Book',
                            fontSize: 21.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 20,
                        child:
                            coinTotal! <= 0
                                ? Container()
                                : Text(
                                  "$coinTotal",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Sagona Book',
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        }
        return Listener(
          onPointerDown: event,
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Image.asset(
                "assets/homepage/green_circle.png",
                width: screenwidth * 0.1,
              ),
              Positioned(
                top: is360x640 ? 6 : 13,
                child: Text(
                  "$text",
                  style: TextStyle(
                    fontFamily: 'Sagona Book',
                    fontSize: 21.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                child:
                    coinTotal! <= 0
                        ? Container()
                        : Text(
                          "$coinTotal",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Sagona Book',
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
              ),
            ],
          ),
        );
      },
    );
  }

  ///////////////
}

class ResponsiveRow extends StatelessWidget {
  final List<Map<String, dynamic>> data;

  const ResponsiveRow({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double screenHeight = constraints.maxHeight;

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:
              data.map<Widget>((item) {
                return Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: screenWidth * 0.05, // Dynamic width
                          height: screenHeight * 0.08, // Dynamic height
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 0.3),
                          ),
                          child: Image.asset(
                            "assets/green_game/btn.png",
                            fit: BoxFit.cover,
                            width: screenWidth * 0.1,
                          ),
                        ),
                        Text(
                          "${item["winner"]}",
                          style: TextStyle(
                            fontFamily: 'Sagona Book',
                            color: Colors.white,
                            fontSize: screenWidth * 0.02, // Dynamic font size
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: screenWidth * 0.05,
                          height: screenHeight * 0.08,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 0.3),
                          ),
                          child: Image.asset(
                            "assets/green_game/btn.png",
                            fit: BoxFit.cover,
                            width: screenWidth * 0.1,
                          ),
                        ),
                        item["xValue"] > 1
                            ? Image.asset(
                              "assets/homepage/winner/${item['xValue']}.png",
                              width: screenWidth * 0.03,
                            )
                            : Text(
                              "Normal",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize:
                                    screenWidth * 0.015, // Adjust font size
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                      ],
                    ),
                  ],
                );
              }).toList(),
        );
      },
    );
  }
}
