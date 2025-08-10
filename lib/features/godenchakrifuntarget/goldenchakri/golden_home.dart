import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/addorcancelbet.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/betok_button_disable.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/check_bet_place.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/golden_wheel_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/goldenwheel_refresh.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/sounda_manager.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/take_back_if_idle.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/take_button_disable.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/ticket_db.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/counternettopay/golden_counter_nettopay_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/get_and_view_result/golden_view_result_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/godlenlast10data/goldenlast10data_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/godlenlast10data/goldenlast10data_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/goldentimercubit/goldenchakritimercubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/goldentimercubit/goldenchakritimerstate.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/lastticketdataclaim/last_ticket_data_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winamountcubit/get_win_amount_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winamountcubit/get_win_amount_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/popup/golden_account_popup.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/popup/golden_cancel_dialog.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/popup/golden_result_dialog.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/green_chakri_claim_ticket_cubit.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_state.dart';
import 'package:diamond/features/utils/forallpopup/onclickmenupopup/low_balance_popup.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gif/gif.dart';
import 'package:intl/intl.dart';

import 'package:rive/rive.dart' as rive;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

List<Map<String, dynamic>> oldlast10data = [];

class GoldenHome extends StatefulWidget {
  const GoldenHome({super.key});

  @override
  State<GoldenHome> createState() => _GoldenHomeState();
}

class _GoldenHomeState extends State<GoldenHome> with TickerProviderStateMixin {
  final FocusNode _betOkFocusNode = FocusNode();
  final FocusNode _takeFocusNode = FocusNode();
  final FocusNode _keyboardFocusNode = FocusNode();

  String outerStateValue = "";

  String winnerImage = "";

  late rive.RiveAnimationController _controller;
  rive.StateMachineController? _circularController;
  TextEditingController _barcodeController = TextEditingController();
  rive.Artboard? _artboard;
  rive.SMIInput<bool>? spinTrigger;
  String currentState = "";

  void _onRiveInit(rive.Artboard artboard) {
    _artboard = artboard;
    _loadStateMachine(); //
    _changeToState(currentState);
  }

  void _loadStateMachine() {
    if (_artboard == null) return;

    if (_circularController != null) {
      _artboard!.removeController(_circularController!);
      _circularController!.dispose();
    }

    _circularController = rive.StateMachineController.fromArtboard(
      _artboard!,
      "slider",
    );
    if (_circularController != null) {
      _artboard!.addController(_circularController!);
      spinTrigger =
          _circularController!.findInput<bool>(currentState)
              as rive.SMIInput<bool>;
    }
  }

  rive.StateMachineController? _flashController; // For "State Machine Flash 1"

  rive.SMIInput<bool>? flashTrigger;

  void _loadStateMachine1() {
    if (_artboard == null) return;

    // Remove existing controller if any
    if (_flashController != null) {
      _artboard!.removeController(_flashController!);
      _flashController!.dispose();
    }

    // print("=========== xvalue   and ===== newxValue $newxValue");
    // Load new controller
    _flashController = rive.StateMachineController.fromArtboard(
      _artboard!,
      newxValue == "2" ? "State Machine Flash 2" : "State Machine Flash 3",
    );
    if (_flashController != null) {
      _artboard!.addController(_flashController!);
      flashTrigger =
          _flashController!.findInput<bool>(
                newxValue == "2" ? "flash2_trigger" : "flash3_trigger",
              )
              as rive.SMIInput<bool>;
    }
  }

  void _spinWheelflash() {
    if (flashTrigger != null) {
      flashTrigger!.value = true;

      // Reset trigger after animation
      Future.delayed(const Duration(milliseconds: 100), () {
        flashTrigger!.value = false;
      });
    }
  }

  bool _isSpinning = false;
  void _spinWheel() {
    if (spinTrigger != null) {
      spinTrigger!.value = true; // Start slider_trigger

      // Keep it running for 6 seconds
      Future.delayed(const Duration(seconds: 6), () {
        spinTrigger!.value = false; // Stop slider_trigger after 6s

        _circularController?.dispose();
        _circularController = null;
        _loadStateMachine1();
        _spinWheelflash();

        // Trigger flash_trigger after stopping slider_trigger
      });
    }
  }

  String newxValue = "1";
  void _changeToState1(String state, String xValue) {
    // print("==========$state======= hello $xValue=========");
    // SoundManager.playSound();
    newxValue = xValue;
    currentState = state;

    _loadStateMachine();
    _spinWheel();
  }

  void _changeToState(String state) {
    currentState = state;
    // print("whell is loading2");
    _loadStateMachine();
    // print("whell is loading3");

    _spinWheel();
    // print("whell is loading4");
  }

  String currentAnimation = "";
  String innerAnimation = "";

  late rive.SimpleAnimation _timeline0;
  late rive.SimpleAnimation _timeline1;
  late rive.SimpleAnimation _timeline2;
  late rive.SimpleAnimation _timeline3;
  late rive.SimpleAnimation _timeline4;

  late rive.SimpleAnimation _timeline5;
  late rive.SimpleAnimation _timeline6;
  late rive.SimpleAnimation _timeline7;
  late rive.SimpleAnimation _timeline8;
  late rive.SimpleAnimation _timeline9;

  void _initializeAnimations() {
    // Initialize animations but keep them paused
    _timeline0 = rive.SimpleAnimation('Timeline 0', autoplay: false);
    _timeline1 = rive.SimpleAnimation('Timeline 1', autoplay: false);
    _timeline2 = rive.SimpleAnimation('Timeline 2', autoplay: false);
    _timeline3 = rive.SimpleAnimation('Timeline 3', autoplay: false);
    _timeline4 = rive.SimpleAnimation('Timeline 4', autoplay: false);
    _timeline5 = rive.SimpleAnimation('Timeline 5', autoplay: false);

    _timeline6 = rive.SimpleAnimation('Timeline 6', autoplay: false);

    _timeline7 = rive.SimpleAnimation('Timeline 7', autoplay: false);
    _timeline8 = rive.SimpleAnimation('Timeline 8', autoplay: false);

    _timeline9 = rive.SimpleAnimation('Timeline 9', autoplay: false);
  }

  bool isPlaying = false;
  String? lastPlayedAnimation;

  void playAnimation(String animationName, String innerAnim) async {
    if (isPlaying && lastPlayedAnimation == animationName) {
      return; // Prevent redundant replays
    }

    _stopBetOKBlinker();

    // Play the sound immediately before activating the animation
    SoundManager.playSound();

    // Reset and activate the corresponding timeline
    switch (animationName) {
      case "Timeline 0":
        _timeline0.instance?.reset();
        _timeline0.isActive = true;
        break;
      case "Timeline 1":
        _timeline1.instance?.reset();
        _timeline1.isActive = true;
        break;
      case "Timeline 2":
        _timeline2.instance?.reset();
        _timeline2.isActive = true;
        break;
      case "Timeline 3":
        _timeline3.instance?.reset();
        _timeline3.isActive = true;
        break;
      case "Timeline 4":
        _timeline4.instance?.reset();
        _timeline4.isActive = true;
        break;
      case "Timeline 5":
        _timeline5.instance?.reset();
        _timeline5.isActive = true;
        break;
      case "Timeline 6":
        _timeline6.instance?.reset();
        _timeline6.isActive = true;
        break;
      case "Timeline 7":
        _timeline7.instance?.reset();
        _timeline7.isActive = true;
        break;
      case "Timeline 8":
        _timeline8.instance?.reset();
        _timeline8.isActive = true;
        break;
      case "Timeline 9":
        _timeline9.instance?.reset();
        _timeline9.isActive = true;
        break;
    }

    lastPlayedAnimation = animationName;
    isPlaying = true;

    // Optionally, set a cooldown if needed (e.g. 1 sec) before allowing next animation
    Future.delayed(Duration(seconds: 1)).then((_) {
      isPlaying = false;
    });

    context.read<GoldenChakriWinnerCubit>().initializeGoldenWinnerSocket();
  }

  // void playAnimation(String animationName, String innerAnim) async {
  //   // print("@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@");
  //   if (isPlaying && lastPlayedAnimation == animationName) {
  //     return; // Prevent redundant replays
  //   }

  //   _stopBetOKBlinker();

  //   // Reset the previous animation before playing the new one
  //   switch (animationName) {
  //     case "Timeline 0":
  //       _timeline0.instance?.reset(); // ✅ Reset before activation
  //       _timeline0.isActive = true;
  //       break;
  //     case "Timeline 1":
  //       _timeline1.instance?.reset();
  //       _timeline1.isActive = true;
  //       break;
  //     case "Timeline 2":
  //       _timeline2.instance?.reset();
  //       _timeline2.isActive = true;
  //       break;
  //     case "Timeline 3":
  //       _timeline3.instance?.reset();
  //       _timeline3.isActive = true;
  //       break;
  //     case "Timeline 4":
  //       _timeline4.instance?.reset();
  //       _timeline4.isActive = true;
  //       break;
  //     case "Timeline 5":
  //       _timeline5.instance?.reset();
  //       _timeline5.isActive = true;
  //       break;
  //     case "Timeline 6":
  //       _timeline6.instance?.reset();
  //       _timeline6.isActive = true;
  //       break;
  //     case "Timeline 7":
  //       _timeline7.instance?.reset();
  //       _timeline7.isActive = true;
  //       break;
  //     case "Timeline 8":
  //       _timeline8.instance?.reset();
  //       _timeline8.isActive = true;
  //       break;
  //     case "Timeline 9":
  //       _timeline9.instance?.reset();
  //       _timeline9.isActive = true;
  //       break;
  //   }

  //   lastPlayedAnimation = animationName; // Store last played animation
  //   isPlaying = true; // Prevent double triggering

  //   Future.delayed(Duration(milliseconds: 500)).then((_) {
  //     SoundManager.playSound();
  //     isPlaying = false; // Allow animation to be played again
  //   });

  //   context.read<GoldenChakriWinnerCubit>().initializeGoldenWinnerSocket();
  // }

  @override
  void dispose() {
    _controller.dispose();
    _timer.cancel();
    _timerTakeImage?.cancel();
    _timerImageBlink?.cancel();
    _gifontroller.dispose();
    // _circularController.dispose();
    SoundManager.stopAllSounds();

    _betOkFocusNode.dispose();
    _takeFocusNode.dispose();
    _keyboardFocusNode.dispose();

    super.dispose();
  }

  bool _toggle = true;
  Timer? _timerchip; // Store the timer reference

  void playChipImageToggle() {
    _timerchip?.cancel(); // Cancel any existing timer before starting a new one
    _timerchip = Timer.periodic(Duration(milliseconds: 300), (timer) {
      if (mounted) {
        setState(() {
          _toggle = !_toggle;
        });
      }
    });
  }

  void stopChipImageToggle() {
    _timerchip?.cancel(); // Cancel the timer to stop animation
    _timerchip = null; // Set to null to prevent accidental reuse
  }

  void getStoredBetData() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      Map<String, dynamic>? retrievedData = await getBetData(); // Get Data

      greenImage0 = retrievedData!["bet0"];
      greenImage1 = retrievedData["bet1"];
      greenImage2 = retrievedData["bet2"];
      greenImage3 = retrievedData["bet3"];
      greenImage4 = retrievedData["bet4"];
      greenImage5 = retrievedData["bet5"];
      greenImage6 = retrievedData["bet6"];
      greenImage7 = retrievedData["bet7"];
      greenImage8 = retrievedData["bet8"];
      greenImage9 = retrievedData["bet9"];
      int total = prefs.getInt("totalGreenImage")!;
      totalGreenImage = total;
    } catch (e) {
      print("========== error occured");
    }
  }

  Future<void> getStoredPrevBetData() async {
    try {
      Map<String, dynamic>? retrievedprevData =
          await getPrevBetData(); // Get Data

      greenImage0 = retrievedprevData!["bet0"];
      greenImage1 = retrievedprevData["bet1"];
      greenImage2 = retrievedprevData["bet2"];
      greenImage3 = retrievedprevData["bet3"];
      greenImage4 = retrievedprevData["bet4"];
      greenImage5 = retrievedprevData["bet5"];
      greenImage6 = retrievedprevData["bet6"];
      greenImage7 = retrievedprevData["bet7"];
      greenImage8 = retrievedprevData["bet8"];
      greenImage9 = retrievedprevData["bet9"];

      totalGreenImage =
          greenImage0 +
          greenImage1 +
          greenImage2 +
          greenImage3 +
          greenImage4 +
          greenImage5 +
          greenImage6 +
          greenImage7 +
          greenImage8 +
          greenImage9;
    } catch (e) {
      print("========== error occured");
    }
  }

  Future<int> getTotalPrevBetData() async {
    int totalStoredGreenImage = 0;
    try {
      Map<String, dynamic>? retrievedprevData =
          await getPrevBetData(); // Get Data

      int greenImage00 = retrievedprevData!["bet0"];
      int greenImage11 = retrievedprevData["bet1"];
      int greenImage22 = retrievedprevData["bet2"];
      int greenImage33 = retrievedprevData["bet3"];
      int greenImage44 = retrievedprevData["bet4"];
      int greenImage55 = retrievedprevData["bet5"];
      int greenImage66 = retrievedprevData["bet6"];
      int greenImage77 = retrievedprevData["bet7"];
      int greenImage88 = retrievedprevData["bet8"];
      int greenImage99 = retrievedprevData["bet9"];

      totalStoredGreenImage =
          greenImage00 +
          greenImage11 +
          greenImage22 +
          greenImage33 +
          greenImage44 +
          greenImage55 +
          greenImage66 +
          greenImage77 +
          greenImage88 +
          greenImage99;
    } catch (e) {
      print("========== error occured");
    }
    return totalStoredGreenImage;
  }

  void resetPrevData() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      setState(() {
        BetokButtonDisable.is_betok_button_disable = false;
        BetokButtonDisable.is_betprev_button_disable = true;
        prefs.setString('prevbetData', "");
        _stopPrevOKBlinker();
      });
    } catch (e) {}
  }

  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().getLast10ResultForGoldenChakri();
    currentAnimation = GoldenWheelState.outerWheelState;
    // _startBetprevBlinker();
    if (BetokButtonDisable.is_betprev_button_disable == false) {
      resetPrevData();
    }
    _initializeAnimations();
    TakeBackIfIdle();
    TakeBackIfIdle.reset();
    SoundManager.playOnScreenStart();

    // getStoredPrevBetData();

    getTicketId();
    getStoredBetData();

    _loadStateMachine();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _betOkFocusNode.requestFocus();
    //   _takeFocusNode.requestFocus();
    //   _keyboardFocusNode.requestFocus();
    // });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _betOkFocusNode.requestFocus();
        _takeFocusNode.requestFocus();
        _keyboardFocusNode.requestFocus();
      });
      if (!GoldenwheelRefresh.hasGoldenWheelNavigated) {
        GoldenwheelRefresh.hasGoldenWheelNavigated = true;

        Future.delayed(Duration(milliseconds: 3000), () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => GoldenHome()),
          );
        });
      }
    });

    // print(" outerstate ${GoldenWheelState.outerWheelState}");
    // print(" outerstate ${currentState}");

    _gifontroller = GifController(vsync: this);
    _startTimerImageBlinking();
    _startBlinking();

    context
        .read<GetLastTicketDataCubit>()
        .initializeGetLastTicketDataCubitSocket();

    _startAnimation();
    context.read<GoldenChakriWinnerCubit>().initializeGoldenWinnerSocket();
    // context.read<golden.DkdWinnerCubit>().initializeDKDWinnerSocket();
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
    _controller = rive.SimpleAnimation("$currentAnimation", autoplay: true);
    outerStateValue = GoldenWheelState.outerWheelState;
  }

  int tempBalance = 0;
  String currentSelectedIndex = "";
  int currentSelectedChipNumber = 0;
  void onChipTap(String s, int? value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      _stopPrevOKBlinker();
      setState(() {
        BetokButtonDisable.is_betok_button_disable = false;
        BetokButtonDisable.is_betprev_button_disable = true;
        prefs.setString('prevbetData', "");
      });
    } catch (e) {}
    if (isDisabled == false || Addorcancelbet.value == false) {
      Addorcancelbet.value = true;
      Addorcancelbet.key = "add";

      stopChipImageToggle();
      currentSelectedIndex = s;
      currentSelectedChipNumber = value!;
    }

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
    "gameId": 4,
  };

  late int mainBalance;

  String betSuccessWithouButtonPress = "";
  void placeBet(value) async {
    setState(() {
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
        "gameId": 4,
      };
    });

    try {
      if (CheckBetPlace.is_betPlace == false) {
        context.read<AuthCubit>().emitConfirmBet(betData);
        clearAllData();
        if (value == 2) {
          betSuccessWithouButtonPress = "Bet Placed Successfully...!";
        }
        _stopBetOKBlinker();
        await saveBetData(betData);
        await savePrevBetData(betData);
      } else {
        _stopBetOKBlinker();
      }
      // is_betPlace = true;
    } catch (e) {}
  }

  Future<void> saveBetData(Map<String, dynamic> betData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(betData); // Convert Map to JSON String
    await prefs.setString('betData', jsonString);
    await prefs.setInt("totalGreenImage", totalGreenImage);
  }

  Future<void> savePrevBetData(Map<String, dynamic> betData) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(betData); // Convert Map to JSON String
    await prefs.setString('prevbetData', jsonString);
  }

  Future<Map<String, dynamic>?> getPrevBetData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('prevbetData');

    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return betData;
  }

  Future<void> resetBetData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('betData', jsonEncode({})); // Reset to empty JSON
    await prefs.setInt("totalGreenImage", 0); // Reset to 0
    await prefs.setString("ticket_id", "");
    // await DatabaseHelper.instance.removeString();
    await StorageService.clearData();
    await deleteFile();

    int totalStoredGreenImage = await getTotalPrevBetData();
    if (totalStoredGreenImage > 0) {
      setState(() {
        TakeButtonDisable.is_takeButtonDisable == true;
        // BetokButtonDisable.is_betok_button_disable = false;
        BetokButtonDisable.is_betprev_button_disable = false;
      });

      _startBetprevBlinker();
    } else {
      setState(() {
        TakeButtonDisable.is_takeButtonDisable == true;
        BetokButtonDisable.is_betok_button_disable = false;
        BetokButtonDisable.is_betprev_button_disable = true;
      });
    }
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

  Future<Map<String, dynamic>?> getBetData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString('betData');

    if (jsonString != null) {
      return jsonDecode(jsonString);
    }
    return betData;
  }

  clearcurrentSelectedChipNumber() {
    setState(() {
      currentSelectedChipNumber = 0;
      currentSelectedIndex = "";
    });
  }

  clearAllData1() {
    currentSelectedIndex = "";
    // currentSelectedChipNumber = 0;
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
    tempBalance = 0;
    storedWinner = null;
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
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
      tempBalance = 0;
      storedWinner = null;
      context.read<BalanceUpdateCubit>().initializeBalanceSocket();

      // _stopPrevOKBlinker();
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

        if (totalGreenImage >= 5) {
          _startBetOKBlinker();
        } else {
          _stopBetOKBlinker();
        }

        if (totalGreenImage < 0) {
          setState(() {
            totalGreenImage = 0;
          });
        }
      });
    } catch (e) {
      // print("Error in countFinalResult()");
    }
  }

  void onDialogClosed(BuildContext context) {
    context.read<BalanceUpdateCubit>().initializeBalanceSocket();
  }

  double _opacity = 0.0;
  late Timer _timer;

  final String starImage = 'assets/goldenchakri/star/Star4.png'; // Single image

  void _startAnimation() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _opacity = 1.0; // Fade in (blow in)
      });

      // Wait before fading out (blow out)
      Future.delayed(Duration(milliseconds: 500), () {
        if (mounted) {
          setState(() {
            _opacity = 0.0; // Fade out (blow out)
          });
        }
      });
    });
  }

  Future<void> getTicketId() async {
    try {
      // final prefs = await SharedPreferences.getInstance();
      // ticket_id = prefs.getString("ticket_id")!;
      ticket_id = (await StorageService.getData())!;
      // print("=============== ticket id in getTicket $ticket_id");
    } catch (e) {}
  }

  bool _isVisible = true;
  Timer? _timerTakeImage;

  void _startBlinking() {
    _timerTakeImage = Timer.periodic(Duration(milliseconds: 200), (timer) {
      setState(() {
        _isVisible = !_isVisible; // Toggle visibility
      });
    });
  }

  bool _isTimerImageVisible = true;
  Timer? _timerImageBlink;

  void _startTimerImageBlinking() {
    _timerImageBlink = Timer.periodic(Duration(milliseconds: 100), (timer) {
      setState(() {
        _isTimerImageVisible = !_isTimerImageVisible; // Toggle visibility
      });
    });
  }

  bool _visibleTimeBlinker = true;
  Timer? _timerBlinker; // Store timer reference

  void _startTimerBlinker() {
    _timerBlinker?.cancel(); // Ensure no duplicate timers
    _timerBlinker = Timer.periodic(Duration(milliseconds: 200), (timer) {
      if (mounted) {
        setState(() {
          _visibleTimeBlinker = !_visibleTimeBlinker;
        });
      }
    });
  }

  // void _stopTimerBlinker() {
  //   _timerBlinker?.cancel(); // Stop the timer
  //   _timerBlinker = null; // Reset timer reference
  // }
  void _stopTimerBlinker() {
    _timerBlinker?.cancel(); // Stop the timer
    _timerBlinker = null; // Reset timer reference

    if (mounted) {
      setState(() {
        _visibleTimeBlinker = true; // Ensure opacity is set to 1 when stopping
      });
    }
  }

  bool _betokvisible = true;
  Timer? _betOKBlinker;
  int value = 0; // Simulating a value that changes

  void _startBetOKBlinker() {
    _betOKBlinker
        ?.cancel(); // Stop any existing timer before starting a new one
    _betOKBlinker = Timer.periodic(Duration(milliseconds: 100), (timer) {
      if (mounted) {
        setState(() {
          _betokvisible = !_betokvisible;
        });
      }
    });
  }

  void _stopBetOKBlinker() {
    _betOKBlinker?.cancel();
    _betOKBlinker = null;
    _betokvisible = true;
    // setState(() {
    //   _betokvisible =
    //       true; // Reset visibility to show image when stopping blinking
    // });
  }

  /////////////////////////// prev bet blinker //////////////////////
  bool _betprevvisible = true;
  Timer? _betprevBlinker;
  // int valueprev = 0; // Simulating a value that changes

  void _startBetprevBlinker() {
    _betOKBlinker
        ?.cancel(); // Stop any existing timer before starting a new one
    _betprevBlinker = Timer.periodic(Duration(milliseconds: 500), (timer) {
      if (mounted) {
        setState(() {
          _betprevvisible = !_betprevvisible;
        });
      }
    });
  }

  void _stopPrevOKBlinker() {
    _betprevBlinker?.cancel();
    _betprevBlinker = null;
    _betprevvisible = true;
    // setState(() {
    //   _betokvisible =
    //       true; // Reset visibility to show image when stopping blinking
    // });
  }
  ///////////////////////////////////////////////////////////////////

  bool _wheelShowFirstImage = true; // Renamed bool variable
  Timer? _wheelTimer; // Renamed Timer variable
  int _elapsedTime = 0;
  bool _wheelTimertoggle = true;

  void playWheelPointerImageToggle() {
    _wheelTimer
        ?.cancel(); // Cancel any existing timer before starting a new one
    _wheelTimer = Timer.periodic(Duration(milliseconds: 300), (timer) {
      if (mounted) {
        setState(() {
          _wheelTimertoggle = !_wheelTimertoggle;
        });
      }
    });
  }

  void stopWheelPointerImageToggle() {
    _wheelTimer?.cancel(); // Cancel the timer to stop animation
    _wheelTimer = null; // Set to null to prevent accidental reuse
  }

  void onBetPressed() {
    _betOkFocusNode.requestFocus();
    SoundManager.playCoin();
    if (totalGreenImage > mainBalance) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: Text("Insufficient Balance..."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text("Close"),
              ),
            ],
          );
        },
      );
    } else {
      if (totalGreenImage >= 5) {
        placeBet(1);
      }
    }
  }

  late final GifController _gifontroller;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    bool isTargetScreenSize = (width <= 1024 && height >= 768);
    bool is1280x720 = width <= 1280 && height >= 720;
    bool is1536x864 = width <= 1536 && height >= 864;
    bool isDesktop = width >= 1024; // Includes 1024px width as desktop

    // print("screen size  $width  * $height");
    if (isTargetScreenSize || is1280x720 || is1536x864 || isDesktop) {
      return SafeArea(
        child: Scaffold(
          body: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                alignment: Alignment(0, -0.9),
                image: AssetImage("assets/goldenchakri/bg1.jpg"),
              ),
            ),
            // color: Colors.red,
            child: Stack(
              children: [
                Container(
                  // color: Colors.red,
                  width: width,
                  height: height,
                  child: Stack(
                    children: [
                      Container(width: width, height: height),

                      Positioned(
                        top: height * 0.05,
                        left: width * 0.09,
                        child: Container(
                          // color: Colors.red,
                          width: width * 0.8,
                          height: height * 0.7,
                          child: BlocConsumer<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            listener: (context, Goldenchakritimerstate) {
                              if (Goldenchakritimerstate
                                  is GoldenchakritimerstateUpdated) {
                                BlocListener<
                                  GetWinAmountCubit,
                                  GetWinAmountState
                                >(
                                  listener: (context, winstate) {
                                    if (winstate is GetWinAmountLoaded) {
                                      setState(() {
                                        isDisabled = true;
                                      });
                                    }
                                  },
                                );
                                if (Goldenchakritimerstate.seconds == 11) {
                                  if (totalGreenImage > mainBalance) {
                                    showLowBalanceDialog(context);
                                    // showDialog(
                                    //   context: context,
                                    //   builder: (BuildContext context) {
                                    //     return AlertDialog(
                                    //       // title: Text("Simple Dialog"),
                                    //       content: Text(
                                    //         "Insufficient Balance...",
                                    //       ),
                                    //       actions: [
                                    //         TextButton(
                                    //           onPressed: () {
                                    //             Navigator.of(
                                    //               context,
                                    //             ).pop(); // Close the dialog
                                    //           },
                                    //           child: Text("Close"),
                                    //         ),
                                    //       ],
                                    //     );
                                    //   },
                                    // );
                                  } else {
                                    if (totalGreenImage >= 5) {
                                      isDisabled ? null : placeBet(2);
                                    } else {
                                      clearAllData();
                                    }
                                  }
                                }
                              }
                              // TODO: implement listener
                            },
                            builder: (context, state) {
                              return BlocBuilder<
                                GoldenChakriTimerCubit,
                                Goldenchakritimerstate
                              >(
                                builder: (context, Goldenchakritimerstate) {
                                  if (Goldenchakritimerstate
                                      is GoldenchakritimerstateUpdated) {
                                    return BlocBuilder<
                                      GoldenChakriWinnerCubit,
                                      GoldenChakriWinnerState
                                    >(
                                      builder: (context, winnerstate) {
                                        if (winnerstate
                                            is GoldenChakriWinnerUpdated) {
                                          getTicketId();
                                          if (Goldenchakritimerstate.seconds ==
                                              54) {
                                            storedWinner = int.parse(
                                              winnerstate.winner.toString(),
                                            );
                                            playChipImageToggle();

                                            try {
                                              if (ticket_id.isNotEmpty) {
                                                context
                                                    .read<GetWinAmountCubit>()
                                                    .initializeWinAmountSocket(
                                                      "$ticket_id",
                                                    );
                                              }
                                            } catch (e) {}
                                          }
                                          if (Goldenchakritimerstate.seconds ==
                                              1) {
                                            String winnerValue =
                                                winnerstate.winner; //

                                            String xvalue = winnerstate.xvalue;

                                            if (winnerValue == "0" ||
                                                winnerValue == "10") {
                                              GoldenWheelState.outerWheelState =
                                                  "Timeline 00";
                                            } else {
                                              GoldenWheelState.outerWheelState =
                                                  "Timeline $winnerValue$winnerValue";
                                            }
                                            playAnimation(
                                              "Timeline ${winnerValue}",
                                              "",
                                            );
                                            _changeToState1(
                                              "slider_trigger",
                                              xvalue,
                                            );
                                          }
                                        }
                                        return Container(
                                          width: width * 0.7,
                                          height: height * 0.7,
                                          child: rive.RiveAnimation.asset(
                                            'assets/goldenchakri/rive/wheel_funtarget.riv',
                                            controllers: [
                                              _controller,
                                              _timeline0,
                                              _timeline1,
                                              _timeline2,
                                              _timeline3,
                                              _timeline4,

                                              _timeline5,
                                              _timeline6,
                                              _timeline7,
                                              _timeline8,
                                              _timeline9,
                                            ],
                                            // fit: BoxFit.contain,
                                            onInit: _onRiveInit,
                                          ),
                                        );
                                      },
                                    );
                                  }
                                  return Container(
                                    width: width * 0.7,
                                    height: height * 0.7,
                                    child: rive.RiveAnimation.asset(
                                      'assets/goldenchakri/rive/wheel_funtarget.riv',
                                      controllers: [
                                        _controller,
                                        _timeline0,
                                        _timeline1,
                                        _timeline2,
                                        _timeline3,
                                        _timeline4,

                                        _timeline5,
                                        _timeline6,
                                        _timeline7,
                                        _timeline8,
                                        _timeline9,
                                      ],
                                      // fit: BoxFit.contain,
                                      onInit: _onRiveInit,
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),

                      // Positioned(
                      //   top: height * 0.05,
                      //   left: width * 0.09,
                      //   child: Container(
                      //     width: width * 0.8,
                      //     height: height * 0.7,
                      //     child: BlocConsumer<GoldenChakriTimerCubit, Goldenchakritimerstate>(
                      //       listener: (context, Goldenchakritimerstate) {
                      //         if (Goldenchakritimerstate is GoldenchakritimerstateUpdated) {
                      //           // Listen for win amount updates
                      //           final winState =
                      //               context.read<GetWinAmountCubit>().state;

                      //           print(
                      //             "@@@@@@@@@@@@@@@@@@@@@ hi state ${ticket_id} @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@",
                      //           );

                      //           if (winState is GetWinAmountLoaded) {
                      //             setState(() {
                      //               isDisabled = true;
                      //             });
                      //           }

                      //           // Handle timer states
                      //           if (Goldenchakritimerstate.seconds == 11) {
                      //             if (totalGreenImage > mainBalance) {
                      //               showDialog(
                      //                 context: context,
                      //                 builder: (BuildContext context) {
                      //                   return AlertDialog(
                      //                     content: Text(
                      //                       "Insufficient Balance...",
                      //                     ),
                      //                     actions: [
                      //                       TextButton(
                      //                         onPressed: () {
                      //                           Navigator.of(context).pop();
                      //                         },
                      //                         child: Text("Close"),
                      //                       ),
                      //                     ],
                      //                   );
                      //                 },
                      //               );
                      //             } else {
                      //               if (totalGreenImage >= 5) {
                      //                 isDisabled ? null : placeBet(2);
                      //               } else {
                      //                 clearAllData();
                      //               }
                      //             }
                      //           }

                      //           // Handle winner states
                      //           final winnerState =
                      //               context
                      //                   .read<GoldenChakriWinnerCubit>()
                      //                   .state;
                      //           if (winnerState is GoldenChakriWinnerUpdated) {
                      //             String winner = winnerState.winner;
                      //             String xvalue = winnerState.xvalue;

                      //             getTicketId();

                      //             if (Goldenchakritimerstate.seconds == 54) {
                      //               storedWinner = int.parse(winner.toString());
                      //               playChipImageToggle();

                      //               try {
                      //                 if (ticket_id.isNotEmpty) {
                      //                   context
                      //                       .read<GetWinAmountCubit>()
                      //                       .initializeWinAmountSocket(
                      //                         ticket_id,
                      //                       );
                      //                 }
                      //               } catch (e) {}
                      //             }

                      //             if (Goldenchakritimerstate.seconds == 1) {
                      //               if (winner == "0" || winner == "10") {
                      //                 GoldenWheelState.outerWheelState =
                      //                     "Timeline 00";
                      //               } else {
                      //                 GoldenWheelState.outerWheelState =
                      //                     "Timeline $winner$winner";
                      //               }
                      //               playAnimation("Timeline $winner", "");
                      //               _changeToState1("slider_trigger", xvalue);
                      //             }
                      //           }
                      //         }
                      //       },
                      //       builder: (context, state) {
                      //         return Container(
                      //           width: width * 0.7,
                      //           height: height * 0.7,
                      //           child: rive.RiveAnimation.asset(
                      //             'assets/goldenchakri/rive/wheel_funtarget.riv',
                      //             controllers: [
                      //               _controller,
                      //               _timeline0,
                      //               _timeline1,
                      //               _timeline2,
                      //               _timeline3,
                      //               _timeline4,
                      //               _timeline5,
                      //               _timeline6,
                      //               _timeline7,
                      //               _timeline8,
                      //               _timeline9,
                      //             ],
                      //             onInit: _onRiveInit,
                      //           ),
                      //         );
                      //       },
                      //     ),
                      //   ),
                      // ),
                      Positioned(
                        bottom: height * 0.173,
                        child: Container(
                          width: width,
                          height: height * 0.45,
                          child: Gif(
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.fill,
                            image: AssetImage(
                              "assets/goldenchakri/gifbg/gifbg.gif",
                            ),
                            controller:
                                _gifontroller, // if duration and fps is null, original gif fps will be used.
                            // fps: 30,
                            duration: const Duration(milliseconds: 500),
                            autostart: Autostart.loop,
                            placeholder: (context) => const Text('Loading...'),
                            onFetchCompleted: () {
                              _gifontroller.reset();
                              _gifontroller.forward();
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.01,
                        right: width * 0.25,
                        child: Container(
                          width: 100,
                          height: 50,
                          child: IconButton(
                            onPressed: () {
                              // context.read<AuthCubit>().getLast10GoldenBets(
                              //   context,
                              //   width,
                              //   height,
                              //   4,
                              //   "Fun Target",
                              // );

                                String newSelectedDate = DateFormat(
                            'yyyy-MM-dd',
                          ).format(DateTime.now());

                          context
                              .read<GoldenGetAndViewResultCubit>()
                              .initializeGetResultsSocket(newSelectedDate, 4);
                          infoDialogBox(context, width, height,4);
                            },
                            icon: Icon(
                              Icons.info,
                              color: Colors.amber,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.05,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            context
                                .read<GetWinAmountCubit>()
                                .initializeWinAmountSocket(ticket_id);
                          },
                          child: Container(
                            child: Stack(
                              // mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  width: width * 0.3,
                                  height: height * 0.2,
                                ),
                                Positioned(
                                  right: width * 0.03,
                                  child: Image.asset(
                                    "assets/goldenchakri/winner.png",
                                    width: width * 0.12,
                                    // height: height * 0.15,
                                  ),
                                ),
                                Positioned(
                                  top: 25,
                                  right: 0,
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/goldenchakri/Group 263.png",
                                        width: width * 0.203,
                                        // height: height * 0.15,
                                      ),
                                      BlocBuilder<
                                        GetWinAmountCubit,
                                        GetWinAmountState
                                      >(
                                        builder: (context, state) {
                                          if (state is GetWinAmountLoaded) {
                                            return Text(
                                              "${state.winAmount}",
                                              style: TextStyle(
                                                fontFamily: 'Sagona Book',
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18.sp,
                                              ),
                                            );
                                          } else if (state
                                              is ZeroAmountLoaded) {
                                            clearAllData1();
                                          }
                                          //  else {
                                          return Text(
                                            "0",
                                            style: TextStyle(
                                              fontFamily: 'Sagona Book',
                                              fontSize: 16.sp,
                                            ),
                                          );
                                          // }
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.22,
                        right: 0,
                        child: Container(
                          child: Stack(
                            // mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: width * 0.2,
                                height: height * 0.2,
                              ),
                              Positioned(
                                right: width * 0.03,
                                child: Image.asset(
                                  "assets/goldenchakri/Last 10 Data.png",
                                  width: width * 0.12,
                                  // height: height * 0.15,
                                ),
                              ),
                              Positioned(
                                top: 10,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/goldenchakri/Group 263.png",
                                      width: width * 0.2,
                                      // height: height * 0.15,
                                    ),
                                    BlocListener<
                                      GoldenLast10dataCubit,
                                      Goldenlast10dataState
                                    >(
                                      listener: (context, state) {
                                        if (state
                                            is Goldenlast10dataStateDataLoaded) {
                                          final List<Map<String, dynamic>>
                                          data =
                                              List<Map<String, dynamic>>.from(
                                                state.data["data"],
                                              ).reversed.toList();

                                          context
                                              .read<GoldenChakriTimerCubit>()
                                              .stream
                                              .listen((Goldenchakritimerstate) {
                                                if (Goldenchakritimerstate
                                                    is GoldenchakritimerstateUpdated) {
                                                  if (Goldenchakritimerstate
                                                              .seconds >
                                                          1 &&
                                                      Goldenchakritimerstate
                                                              .seconds <
                                                          54) {
                                                    oldlast10data = data;
                                                  }
                                                }
                                              });
                                        }
                                      },
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/goldenchakri/Group 263.png",
                                            width: width * 0.2,
                                          ),
                                          Container(
                                            width: width * 0.17,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children:
                                                  oldlast10data.map<Widget>((
                                                    item,
                                                  ) {
                                                    return Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        SizedBox(width: 2),
                                                        Text(
                                                          "${item["winner"]}",
                                                          style: TextStyle(
                                                            fontFamily:
                                                                'Sagona Book',
                                                            color: Colors.black,
                                                            fontSize: 15.sp,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        ),
                                                        SizedBox(width: 3),
                                                      ],
                                                    );
                                                  }).toList(),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // BlocBuilder<
                                    //   Card16Last10dataCubit,
                                    //   Card16Last10DataState
                                    // >(
                                    //   builder: (context, state) {
                                    //     if (state is Card1610DataLoaded) {
                                    //       final List<Map<String, dynamic>> data =
                                    //           List<Map<String, dynamic>>.from(
                                    //             state.data["data"],
                                    //           ).reversed.toList();

                                    //       return BlocBuilder<
                                    //         GoldenChakriTimerCubit,
                                    //         Goldenchakritimerstate
                                    //       >(
                                    //         builder: (context, Goldenchakritimerstate) {
                                    //           if (Goldenchakritimerstate is GoldenchakritimerstateUpdated) {
                                    //             if (Goldenchakritimerstate.seconds > 1 &&
                                    //                 Goldenchakritimerstate.seconds < 54) {
                                    //               oldlast10data = data;
                                    //               return Container(
                                    //                 width: width * 0.17,
                                    //                 child: Row(
                                    //                   mainAxisAlignment:
                                    //                       MainAxisAlignment
                                    //                           .center,
                                    //                   children:
                                    //                       data.map<Widget>((
                                    //                         item,
                                    //                       ) {
                                    //                         return Row(
                                    //                           mainAxisAlignment:
                                    //                               MainAxisAlignment
                                    //                                   .spaceBetween,
                                    //                           children: [
                                    //                             SizedBox(
                                    //                               width: 2,
                                    //                             ),
                                    //                             Text(
                                    //                               "${item["winner"]}",
                                    //                               style: TextStyle(
                                    //                                 fontFamily:
                                    //                                     'Sagona Book',
                                    //                                 color:
                                    //                                     Colors
                                    //                                         .black,
                                    //                                 fontSize:
                                    //                                     15.sp,
                                    //                                 fontWeight:
                                    //                                     FontWeight
                                    //                                         .bold,
                                    //                               ),
                                    //                             ),
                                    //                             SizedBox(
                                    //                               width: 3,
                                    //                             ),
                                    //                           ],
                                    //                         );
                                    //                       }).toList(),
                                    //                 ),
                                    //               );
                                    //             }
                                    //           }
                                    //           return Container(
                                    //             width: width * 0.17,
                                    //             child: Row(
                                    //               mainAxisAlignment:
                                    //                   MainAxisAlignment.center,
                                    //               children:
                                    //                   oldlast10data.map<Widget>((
                                    //                     item,
                                    //                   ) {
                                    //                     return Row(
                                    //                       mainAxisAlignment:
                                    //                           MainAxisAlignment
                                    //                               .spaceBetween,
                                    //                       children: [
                                    //                         SizedBox(width: 2),
                                    //                         Text(
                                    //                           "${item["winner"]}",
                                    //                           style: TextStyle(
                                    //                             fontFamily:
                                    //                                 'Sagona Book',
                                    //                             color:
                                    //                                 Colors.black,
                                    //                             fontSize: 15.sp,
                                    //                             fontWeight:
                                    //                                 FontWeight
                                    //                                     .bold,
                                    //                           ),
                                    //                         ),
                                    //                         SizedBox(width: 3),
                                    //                       ],
                                    //                     );
                                    //                   }).toList(),
                                    //             ),
                                    //           );
                                    //         },
                                    //       );
                                    //     }
                                    //     // Provide a default return widget for cases when the state is not `Card1610DataLoaded`
                                    //     return Container(
                                    //       width: width * 0.17,
                                    //       child: Row(
                                    //         mainAxisAlignment:
                                    //             MainAxisAlignment.center,
                                    //         children:
                                    //             oldlast10data.map<Widget>((item) {
                                    //               return Row(
                                    //                 mainAxisAlignment:
                                    //                     MainAxisAlignment
                                    //                         .spaceBetween,
                                    //                 children: [
                                    //                   SizedBox(width: 2),
                                    //                   Text(
                                    //                     "${item["winner"]}",
                                    //                     style: TextStyle(
                                    //                       fontFamily:
                                    //                           'Sagona Book',
                                    //                       color: Colors.black,
                                    //                       fontSize: 15.sp,
                                    //                       fontWeight:
                                    //                           FontWeight.bold,
                                    //                     ),
                                    //                   ),
                                    //                   SizedBox(width: 3),
                                    //                 ],
                                    //               );
                                    //             }).toList(),
                                    //       ),
                                    //     );
                                    //   },
                                    // ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      ///////////////////////////////////////////
                      Positioned(
                        top: height * 0.05,
                        left: 0,
                        child: Container(
                          child: Stack(
                            // mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                width: width * 0.3,
                                height: height * 0.2,
                              ),
                              Positioned(
                                top: 0,
                                left: width * 0.07,
                                child: Image.asset(
                                  "assets/goldenchakri/score.png",
                                  width: width * 0.09,
                                  // height: height * 0.15,
                                ),
                              ),
                              Positioned(
                                top: 25,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/goldenchakri/Group 263.png",
                                      width: width * 0.22,
                                      // height: height * 0.15,
                                    ),
                                    tempBalance != 0
                                        ? Text(
                                          "${int.parse((savedBalance).toString()).toStringAsFixed(2)}",
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'Sagona Book',
                                          ),
                                        )
                                        : BlocBuilder<
                                          BalanceUpdateCubit,
                                          BalanceUpdateState
                                        >(
                                          builder: (context, state) {
                                            if (state is BalanceLoaded) {
                                              // print("print balance ${state.balance}");
                                              mainBalance = int.parse(
                                                state.balance.toString(),
                                              );
                                              return Text(
                                                "${int.parse(state.balance.toString()).toStringAsFixed(2)}",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'Sagona Book',
                                                ),
                                              );
                                            }
                                            return Text("");
                                          },
                                        ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        right: 3,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: width * 0.08,
                            child: Image.asset(
                              "assets/goldenchakri/exit (1).png",
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        left: 3,
                        child: Container(
                          width: width * 0.1,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset("assets/goldenchakri/Take.png"),
                              Text(
                                totalGreenImage > 0 ? "$totalGreenImage" : "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Positioned(
                      //   bottom: height * 0.21,
                      //   right: 0,
                      //   child: RawKeyboardListener(
                      //     focusNode: _betOkFocusNode,
                      //     onKey: (RawKeyEvent event) {
                      //       if (event is RawKeyDownEvent &&
                      //           event.logicalKey == LogicalKeyboardKey.enter) {
                      //         print("============ bet ok enter pressed======");
                      //         onBetPressed(); // // //
                      //       }
                      //     },
                      //     child: GestureDetector(
                      //       onTap: onBetPressed,
                      //       child: Container(
                      //         width: MediaQuery.of(context).size.width * 0.12,
                      //         child: Stack(
                      //           alignment: Alignment.center,
                      //           children: [
                      //             AnimatedOpacity(
                      //               duration: Duration(milliseconds: 100),
                      //               opacity: _betokvisible ? 1.0 : 0.5,
                      //               child: Image.asset(
                      //                 "assets/goldenchakri/Take.png",
                      //               ),
                      //             ),
                      //             Text(
                      //               "Bet Ok",
                      //               style: TextStyle(
                      //                 color: Colors.white,
                      //                 fontSize: 14,
                      //                 fontFamily: 'Sagona Book',
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      // Positioned(
                      //   bottom: height * 0.2,
                      //   left: 3,
                      //   child: Row(
                      //     children: [
                      //       RawKeyboardListener(
                      //         focusNode:
                      //             _takeFocusNode, // Ensures the widget can receive key events
                      //         // autofocus:
                      //         //     true, // Automatically focuses when the widget appears
                      //         onKey: (RawKeyEvent event) {
                      //           if (event is RawKeyDownEvent &&
                      //               event.logicalKey ==
                      //                   LogicalKeyboardKey.space) {
                      //             context
                      //                 .read<GetWinAmountCubit>()
                      //                 .pressTakeAndClaimAmount("$ticketId");
                      //             clearAllData(); //
                      //             resetBetData();
                      //           }
                      //         },
                      //         child: GestureDetector(
                      //           onTap: () {
                      //             _takeFocusNode.requestFocus();
                      //             context
                      //                 .read<GetWinAmountCubit>()
                      //                 .pressTakeAndClaimAmount("$ticketId");
                      //             clearAllData(); //
                      //             resetBetData();
                      //           },
                      //           child: Container(
                      //             width: width * 0.15,
                      //             height: height * 0.06,
                      //             child: Stack(
                      //               alignment: Alignment.center,
                      //               children: [
                      //                 Image.asset(
                      //                   "assets/goldenchakri/Take.png",
                      //                 ),
                      //                 BlocBuilder<
                      //                   GetWinAmountCubit,
                      //                   GetWinAmountState
                      //                 >(
                      //                   builder: (context, state) {
                      //                     if (state is GetWinAmountLoaded) {
                      //                       if (state.winAmount > 0) {
                      //                         isDisabled = true;
                      //                         return AnimatedOpacity(
                      //                           duration: Duration(
                      //                             milliseconds: 200,
                      //                           ),
                      //                           opacity: _isVisible ? 0.8 : 0.1,
                      //                           child: Image.asset(
                      //                             "assets/goldenchakri/takeblink.png",
                      //                             height: 100,
                      //                             width: 100,
                      //                           ),
                      //                         );
                      //                       }
                      //                     }

                      //                     return Container();
                      //                   },
                      //                 ),
                      //                 Text(
                      //                   "Take",
                      //                   style: TextStyle(
                      //                     color: Colors.white,
                      //                     fontSize: 14.sp,
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //       ),
                      //       SizedBox(width: width * 0.02),
                      //       GestureDetector(
                      //         onTap: () {
                      //           if (CheckBetPlace.is_betPlace || isDisabled) {
                      //           } else {
                      //             SoundManager.playWin();
                      //             _stopBetOKBlinker();
                      //             clearAllData();
                      //           }

                      //           // stopChipImageToggle();
                      //         },
                      //         child: Container(
                      //           width: width * 0.12,
                      //           child: Stack(
                      //             alignment: Alignment.center,
                      //             children: [
                      //               Image.asset(
                      //                 "assets/goldenchakri/CancelBet.png",
                      //               ),
                      //               Text(
                      //                 "Cancel Bet",
                      //                 style: TextStyle(
                      //                   color: Colors.white,
                      //                   fontSize: 11.sp,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // Wrap everything inside a single RawKeyboardListener
                      BlocListener<GetWinAmountCubit, GetWinAmountState>(
                        listener: (context, wstate) {
                          if (wstate is GetWinAmountLoaded) {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = false;
                              BetokButtonDisable.is_betok_button_disable = true;
                            });
                          } else {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = true;
                              BetokButtonDisable.is_betok_button_disable =
                                  false;
                            });
                          }
                          if (wstate is GetWinAmountInitial) {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = true;
                              BetokButtonDisable.is_betok_button_disable =
                                  false;
                            });
                          }
                        },
                        child: RawKeyboardListener(
                          focusNode:
                              _keyboardFocusNode, // This will ensure key events are detected
                          autofocus: true,
                          onKey: (RawKeyEvent event) {
                            if (event is RawKeyDownEvent) {
                              if (event.logicalKey ==
                                  LogicalKeyboardKey.enter) {
                                // print("============ bet ok enter pressed ======");
                                BetokButtonDisable.is_betok_button_disable ==
                                        true
                                    ? null
                                    : onBetPressed();
                              } else if (event.logicalKey ==
                                  LogicalKeyboardKey.space) {
                                if (TakeButtonDisable.is_takeButtonDisable ==
                                    false) {
                                  context
                                      .read<GetWinAmountCubit>()
                                      .pressTakeAndClaimAmount("$ticket_id");
                                  clearAllData();
                                  resetBetData();
                                }
                              }
                            }
                          },
                          child: Stack(
                            children: [
                              // Bet OK Button (Enter Key)
                              BetokButtonDisable.is_betprev_button_disable ==
                                      false
                                  ? Positioned(
                                    bottom: height * 0.21,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap: () async {
                                        await getStoredPrevBetData();

                                        resetPrevData();
                                      },

                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                            0.12,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            AnimatedOpacity(
                                              duration: Duration(
                                                milliseconds: 100,
                                              ),
                                              opacity:
                                                  _betprevvisible ? 1.0 : 0.5,
                                              child: Image.asset(
                                                "assets/goldenchakri/BetOk.png",
                                              ),
                                            ),
                                            Text(
                                              "Prev Bet",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                  : Positioned(
                                    bottom: height * 0.21,
                                    right: 0,
                                    child: GestureDetector(
                                      onTap:
                                          BetokButtonDisable
                                                      .is_betok_button_disable ==
                                                  true
                                              ? null
                                              : onBetPressed, //
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width *
                                            0.12,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            AnimatedOpacity(
                                              duration: Duration(
                                                milliseconds: 100,
                                              ),
                                              opacity:
                                                  _betokvisible ? 1.0 : 0.5,
                                              child: Image.asset(
                                                "assets/goldenchakri/BetOk.png",
                                              ),
                                            ),
                                            Text(
                                              "Bet Ok",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),

                              // Take Button (Space Key)
                              Positioned(
                                bottom: height * 0.2,
                                left: 3,
                                child: Row(
                                  children: [
                                    Platform.isWindows
                                        ? GestureDetector(
                                          onTap: () {
                                            context
                                                .read<GetWinAmountCubit>()
                                                .pressTakeAndClaimAmount(
                                                  "$ticket_id",
                                                );

                                            clearAllData(); //
                                            resetBetData();
                                            // context.read<GetWinAmountCubit>().initializeWinAmountSocket(64335512);
                                          },
                                          child: Container(
                                            width: width * 0.15,
                                            height: height * 0.06,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/goldenchakri/Take.png",
                                                ),
                                                BlocBuilder<
                                                  GetWinAmountCubit,
                                                  GetWinAmountState
                                                >(
                                                  builder: (context, state) {
                                                    if (state
                                                            is GetWinAmountLoaded &&
                                                        state.winAmount > 0) {
                                                      isDisabled = true;
                                                      return AnimatedOpacity(
                                                        duration: Duration(
                                                          milliseconds: 200,
                                                        ),
                                                        opacity:
                                                            _isVisible
                                                                ? 0.8
                                                                : 0.1,
                                                        child: Image.asset(
                                                          "assets/goldenchakri/takeblink.png",
                                                          height: 100,
                                                          width: 100,
                                                        ),
                                                      );
                                                    }
                                                    return Container();
                                                  },
                                                ),
                                                SizedBox(
                                                  width:
                                                      MediaQuery.of(
                                                        context,
                                                      ).size.width *
                                                      0.1,
                                                  child: TextFormField(
                                                    // focusNode: _usernameFocusNode,
                                                    onFieldSubmitted: (value) {
                                                      context
                                                          .read<
                                                            GetWinAmountCubit
                                                          >()
                                                          .claimAmount(
                                                            _barcodeController.text,
                                                            context,
                                                          );
                                                        clearAllData();

                                                      setState(() {
                                                        _barcodeController
                                                            .text = "";
                                                      });
                                                    },
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.normal,
                                                      color: Colors.white,
                                                    ),
                                                    controller:
                                                        _barcodeController,
                                                    decoration:
                                                        _inputDecoration(
                                                          'CLAIM',
                                                        ),
                                                    validator:
                                                        (value) =>
                                                            value!.isEmpty
                                                                ? ''
                                                                : null,
                                                  ),
                                                ),
                                                // Text(
                                                //   "CLAIM",
                                                //   style: TextStyle(
                                                //     color: Colors.white,
                                                //     fontSize: 14.sp,
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                          ),
                                        )
                                        : GestureDetector(
                                          onTap: () {
                                            if (TakeButtonDisable
                                                    .is_takeButtonDisable ==
                                                false) {
                                              context
                                                  .read<GetWinAmountCubit>()
                                                  .pressTakeAndClaimAmount(
                                                    "$ticket_id",
                                                  );

                                              clearAllData(); //
                                              resetBetData();
                                            }
                                          },
                                          child: Container(
                                            width: width * 0.15,
                                            height: height * 0.06,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/goldenchakri/Take.png",
                                                ),
                                                BlocBuilder<
                                                  GetWinAmountCubit,
                                                  GetWinAmountState
                                                >(
                                                  builder: (context, state) {
                                                    if (state
                                                            is GetWinAmountLoaded &&
                                                        state.winAmount > 0) {
                                                      isDisabled = true;
                                                      return AnimatedOpacity(
                                                        duration: Duration(
                                                          milliseconds: 200,
                                                        ),
                                                        opacity:
                                                            _isVisible
                                                                ? 0.8
                                                                : 0.1,
                                                        child: Image.asset(
                                                          "assets/goldenchakri/takeblink.png",
                                                          height: 100,
                                                          width: 100,
                                                        ),
                                                      );
                                                    }
                                                    return Container();
                                                  },
                                                ),
                                                Text(
                                                  "Take",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14.sp,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                    SizedBox(width: width * 0.02),
                                    GestureDetector(
                                      onTap: () {
                                        if (CheckBetPlace.is_betPlace ||
                                            isDisabled) {
                                        } else {
                                          _stopBetOKBlinker();
                                          clearAllData();
                                        }
                                      },
                                      child: Container(
                                        width: width * 0.12,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/goldenchakri/CancelBet.png",
                                            ),
                                            Text(
                                              "Cancel Bet",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 11.sp,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: 0,
                        left: width * 0.13,
                        // right: 0,
                        child: Container(
                          // color: Colors.red,
                          width: width * 0.75,
                          height: height * 0.06,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/RectBox1.png",
                                width: width * 0.75,
                                height: height * 0.06,
                                fit: BoxFit.fill,
                              ),
                              BlocBuilder<
                                GoldenChakriTimerCubit,
                                Goldenchakritimerstate
                              >(
                                builder: (context, state) {
                                  if (state is GoldenchakritimerstateUpdated) {
                                    if (state.seconds == 50) {
                                        clearAllData1();
                                  resetBetData();
                                    }
                                    if (state.seconds < 11) {
                                      return Text(
                                        betSuccessWithouButtonPress != ""
                                            ? betSuccessWithouButtonPress
                                            : "Betting Time Is Over!",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                          fontFamily: 'Sagona Book',
                                        ),
                                      );
                                    }
                                    if ((state.seconds > 11 &&
                                        state.seconds < 53)) {
                                      return BlocBuilder<
                                        GetWinAmountCubit,
                                        GetWinAmountState
                                      >(
                                        builder: (context, winstate) {
                                          if (winstate is GetWinAmountLoaded) {
                                            return Text(
                                              "Congratulations!!! You Win",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.sp,
                                                color: Colors.red,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            );
                                          } else if (CheckBetPlace
                                                  .is_betPlace ==
                                              true) {
                                            return Text(
                                              "Bet Placed Successfully...!",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.sp,
                                                color: Colors.red,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            );
                                          }
                                          return Text(
                                            "Please Bet To Start Game. Minimum Bet=5",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.sp,
                                              fontFamily: 'Sagona Book',
                                            ),
                                          );
                                        },
                                      );
                                    }
                                  }
                                  return Text(
                                    "Please Bet To Start Game. Minimum Bet=5",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                      fontFamily: 'Sagona Book',
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: height * 0.235,
                        left: width * 0.002,
                        child: Container(
                          child: AnimatedOpacity(
                            duration: Duration(milliseconds: 200),
                            opacity: _visibleTimeBlinker ? 1.0 : 0.5, //
                            child: Image.asset(
                              'assets/goldenchakri/Group 263.png',
                              width: width * 0.22,
                              // height: 150,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.22,
                        left: 0,
                        child: Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/time.png",
                                width: width * 0.06,

                                // height: height * 0.15,
                              ),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: width * 0.22,
                                    height: height * 0.01,
                                  ),
                                  // Image.asset(
                                  //   "assets/goldenchakri/Group 263.png",
                                  //   width: width * 0.22,
                                  //   // height: height * 0.15,
                                  // ),
                                  BlocBuilder<
                                    GoldenChakriTimerCubit,
                                    Goldenchakritimerstate
                                  >(
                                    builder: (context, state) {
                                      if (state
                                          is GoldenchakritimerstateUpdated) {
                                        if (state.seconds == 16) {
                                          _startTimerBlinker();
                                          Future.delayed(
                                            Duration(seconds: 6),
                                          ).then((_) {
                                            _stopTimerBlinker();
                                          });
                                        }
                                        if (state.seconds == 11) {
                                          stopChipImageToggle();
                                        }
                                        if (state.seconds == 51) {}
                                        if (state.seconds == 56) {
                                          SoundManager.playWin();
                                          playWheelPointerImageToggle();
                                        }
                                        if (state.seconds == 4) {
                                          stopWheelPointerImageToggle();
                                        }
                                        if (state.seconds == 50) {
                                          // Remove the delay and ensure clean start
                                          SoundManager.playTimer();
                                        }
                                        if (state.seconds == 10) {
                                          // Ensure immediate stop
                                          SoundManager.stopTimer();
                                        }

                                        if (state.seconds == 1) {
                                          // SoundManager.playSound();
                                          context
                                              .read<AuthCubit>()
                                              .getLast10ResultForGoldenChakri();
                                        }

                                        int minutes = state.seconds ~/ 60;
                                        int seconds = state.seconds % 60;

                                        String formattedTime =
                                            "$minutes:${seconds.toString().padLeft(2, '0')}";

                                        return Text(
                                          formattedTime,
                                          style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'DS-Digital',
                                          ),
                                        );
                                      }
                                      return Text("");
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: height * 0.05,
                        left: 0,
                        right: 0,
                        child: MultiBlocListener(
                          listeners: [
                            BlocListener<
                              GoldenChakriTimerCubit,
                              Goldenchakritimerstate
                            >(
                              listener: (context, state) {
                                if (state is GoldenchakritimerstateUpdated) {
                                  if (state.seconds == 53) {
                                    setState(() {
                                      isDisabled = true;
                                    });
                                  } else if (state.seconds <= 11 ||
                                      state.seconds >= 52) {
                                    setState(() {
                                      isDisabled = true;
                                    });
                                  } else {
                                    setState(() {
                                      isDisabled = false;
                                    });
                                  }
                                  // if (state.seconds == 50) {
                                  //   TakeBackIfIdle.takeBackIfIdle += 1;
                                  //   if (TakeBackIfIdle.takeBackIfIdle == 1) {
                                  //     return;
                                  //   }
                                  //   print(
                                  //     "&&&&&&&&&&&&&&&&&&&&&&&& ${TakeBackIfIdle.takeBackIfIdle}",
                                  //   );
                                  //   if (CheckBetPlace.is_betPlace) {
                                  //     setState(() {
                                  //       TakeBackIfIdle();
                                  //       TakeBackIfIdle.reset();
                                  //     });
                                  //   }
                                  //   if (TakeBackIfIdle.takeBackIfIdle == 2) {
                                  //     TakeBackIfIdle();

                                  //     TakeBackIfIdle.reset();

                                  //     Navigator.push(
                                  //       context,
                                  //       MaterialPageRoute(
                                  //         builder: (context) => GameSelection(),
                                  //       ),
                                  //     );
                                  //   }
                                  // }
                                }
                              },
                            ),
                            BlocListener<GetWinAmountCubit, GetWinAmountState>(
                              listener: (context, state) {
                                if (state is ZeroAmountLoaded) {
                                  clearAllData1();
                                } else if (state is GetWinAmountLoaded) {
                                  setState(() {
                                    isDisabled = true;

                                    // currentSelectedChipNumber = 0;
                                  });
                                }
                              },
                            ),
                          ],
                          child:
                              isDisabled || CheckBetPlace.is_betPlace
                                  ? Container(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: List.generate(10, (index) {
                                        final chipNumber =
                                            index == 9 ? 0 : index + 1;
                                        final greenImage =
                                            _getGreenImageForChip(chipNumber);

                                        return addChip(
                                          event: (_) {},
                                          width: width,
                                          height: height,
                                          placedValue: greenImage,
                                          chipNumber: chipNumber,
                                        );
                                      }),
                                    ),
                                  )
                                  : RawKeyboardListener(
                                    focusNode: _keyboardFocusNode,
                                    autofocus: true,
                                    onKey: _handleKeyboardInput,
                                    child: Container(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: List.generate(10, (index) {
                                          final chipNumber =
                                              index == 9 ? 0 : index + 1;
                                          final greenImage =
                                              _getGreenImageForChip(chipNumber);

                                          return addChip(
                                            event:
                                                (event) => _handleChipEvent(
                                                  event,
                                                  chipNumber,
                                                  greenImage,
                                                ),
                                            width: width,
                                            height: height,
                                            placedValue: greenImage,
                                            chipNumber: chipNumber,
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                        ),
                      ),

                      Positioned(
                        top: height * 0.49,
                        right: 0,
                        child: Container(
                          width: width * 0.25,
                          height: height * 0.06,
                          decoration: BoxDecoration(
                            color: Color(0xFFd5c468).withOpacity(0.6),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20), // Top-left corner
                              bottomLeft: Radius.circular(
                                20,
                              ), // Bottom-left corner
                            ),
                          ),
                          child: BlocBuilder<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            builder: (context, state) {
                              if (state is GoldenchakritimerstateUpdated) {
                                if (state.seconds < 11) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 100.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 500.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 1000.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 5000.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                if (state.seconds < 60) {
                                  return BlocBuilder<
                                    GetWinAmountCubit,
                                    GetWinAmountState
                                  >(
                                    builder: (context, winstate) {
                                      if (winstate is GetWinAmountLoaded) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 100.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 500.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 1000.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 5000.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip100",
                                                          100,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 100
                                                  ? "assets/goldenchakri/chip 100100.png"
                                                  : "assets/goldenchakri/chip 100.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip500",
                                                          500,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 500
                                                  ? "assets/goldenchakri/chip 500500.png"
                                                  : "assets/goldenchakri/chip 500.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: //
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip1000",
                                                          1000,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 1000
                                                  ? "assets/goldenchakri/chip 10001000.png"
                                                  : "assets/goldenchakri/chip 1000.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip5000",
                                                          5000,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 5000
                                                  ? "assets/goldenchakri/chip 50005.png"
                                                  : "assets/goldenchakri/chip 5000.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              }
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip100", 100),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 100.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip500", 500),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 500.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: //
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip1000", 1000),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 1000.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip5000", 5000),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 5000.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.49,
                        left: 0,
                        child: Container(
                          width: width * 0.25,
                          height: height * 0.06,
                          decoration: BoxDecoration(
                            color: Color(0xFFd5c468).withOpacity(0.6),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(30), // Top-left corner
                              bottomRight: Radius.circular(
                                30,
                              ), // Bottom-left corner
                            ),
                          ),
                          child: BlocBuilder<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            builder: (context, state) {
                              if (state is GoldenchakritimerstateUpdated) {
                                if (state.seconds < 11) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 1.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 5.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 10.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 50.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                if (state.seconds < 60) {
                                  return BlocBuilder<
                                    GetWinAmountCubit,
                                    GetWinAmountState
                                  >(
                                    builder: (context, winstate) {
                                      if (winstate is GetWinAmountLoaded) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            GestureDetector(
                                              behavior: HitTestBehavior.opaque,
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 1.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 5.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 10.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 50.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTap:
                                                () => //
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap("chip1", 1),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 1
                                                  ? "assets/goldenchakri/chip 11.png"
                                                  : "assets/goldenchakri/chip 1.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap("chip5", 5),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 5
                                                  ? "assets/goldenchakri/chip 55.png"
                                                  : "assets/goldenchakri/chip 5.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip10",
                                                          10,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 10
                                                  ? "assets/goldenchakri/chip 1010.png"
                                                  : "assets/goldenchakri/chip 10.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip50",
                                                          50,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 50
                                                  ? "assets/goldenchakri/chip 5050.png"
                                                  : "assets/goldenchakri/chip 50.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              }
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip1", 1),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 1.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip5", 5),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 5.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip10", 10),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 10.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip50", 50),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 50.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Positioned(
                //   top: height * 0.316,
                //   left: width * 0.413,
                //   child: Container(
                //     width: width * 0.14,
                //     height: height * 0.14, // Ensure height is set

                //     child: rive.RiveAnimation.asset(
                //       'assets/goldenchakri/rive/slider_funtarget.riv',
                //       controllers: [_circularController],
                //       fit: BoxFit.fill,
                //     ),
                //   ),
                // ),
                Positioned(
                  top: height * 0.025,
                  left: width * 0.46,
                  child: Container(
                    // width: width * 0.25,
                    // height: height * 0.35,
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 100),
                      child: Image.asset(
                        height: height * 0.1,
                        _wheelTimertoggle
                            ? "assets/goldenchakri/wheelpointer.png"
                            : "assets/goldenchakri/wheelpointer1.png",
                        fit: BoxFit.cover,
                        key: ValueKey<bool>(
                          _wheelTimertoggle,
                        ), // Ensures smooth transition
                        // height: height * 0.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else {
      ///////////////// this is mobile view/////////////////////////////

      return SafeArea(
        child: Scaffold(
          body: Container(
            width: width,
            height: height,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                alignment: Alignment(0, 1),
                image: AssetImage("assets/goldenchakri/bg1.jpg"),
              ),
            ),
            // color: Colors.red,
            child: Stack(
              children: [
                Container(
                  // color: Colors.red,
                  width: width,
                  height: height,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(width: width, height: height),

                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          // color: Colors.red,
                          width: width * 0.75,
                          height: height * 0.75,
                          child:
                          //BlocConsumer<GoldenChakriTimerCubit, Goldenchakritimerstate>(
                          //   listener: (context, Goldenchakritimerstate) {
                          //     if (Goldenchakritimerstate is GoldenchakritimerstateUpdated) {
                          //       // Listen for win amount updates
                          //       final winState =
                          //           context.read<GetWinAmountCubit>().state;
                          //       if (winState is GetWinAmountLoaded) {
                          //         setState(() {
                          //           isDisabled = true;
                          //         });
                          //       }
                          //       // Handle timer states
                          //       if (Goldenchakritimerstate.seconds == 11) {
                          //         if (totalGreenImage > mainBalance) {
                          //           showDialog(
                          //             context: context,
                          //             builder: (BuildContext context) {
                          //               return AlertDialog(
                          //                 content: Text(
                          //                   "Insufficient Balance...",
                          //                 ),
                          //                 actions: [
                          //                   TextButton(
                          //                     onPressed: () {
                          //                       Navigator.of(context).pop();
                          //                     },
                          //                     child: Text("Close"),
                          //                   ),
                          //                 ],
                          //               );
                          //             },
                          //           );
                          //         } else {
                          //           if (totalGreenImage >= 5) {
                          //             isDisabled ? null : placeBet(2);
                          //           } else {
                          //             clearAllData();
                          //           }
                          //         }
                          //       }
                          //       // Handle winner states
                          //       final winnerState =
                          //           context
                          //               .read<GoldenChakriWinnerCubit>()
                          //               .state;
                          //       if (winnerState is GoldenChakriWinnerUpdated) {
                          //         String winner = winnerState.winner;
                          //         String xvalue = winnerState.xvalue;
                          //         getTicketId();
                          //         if (Goldenchakritimerstate.seconds == 54) {
                          //           storedWinner = int.parse(winner.toString());
                          //           playChipImageToggle();
                          //           try {
                          //             if (ticket_id.isNotEmpty) {
                          //               context
                          //                   .read<GetWinAmountCubit>()
                          //                   .initializeWinAmountSocket(
                          //                     ticket_id,
                          //                   );
                          //             }
                          //           } catch (e) {}
                          //         }
                          //         if (Goldenchakritimerstate.seconds == 1) {
                          //           if (winner == "0" || winner == "10") {
                          //             GoldenWheelState.outerWheelState =
                          //                 "Timeline 00";
                          //           } else {
                          //             GoldenWheelState.outerWheelState =
                          //                 "Timeline $winner$winner";
                          //           }
                          //           playAnimation("Timeline $winner", "");
                          //           _changeToState1("slider_trigger", xvalue);
                          //         }
                          //       }
                          //     }
                          //   },
                          //   builder: (context, state) {
                          //     return Container(
                          //       width: width * 0.91,
                          //       height: height * 0.91,
                          //       child: rive.RiveAnimation.asset(
                          //         'assets/goldenchakri/rive/wheel_funtarget.riv',
                          //         controllers: [
                          //           _controller,
                          //           _timeline0,
                          //           _timeline1,
                          //           _timeline2,
                          //           _timeline3,
                          //           _timeline4,
                          //           _timeline5,
                          //           _timeline6,
                          //           _timeline7,
                          //           _timeline8,
                          //           _timeline9,
                          //         ],
                          //         onInit: _onRiveInit,
                          //       ),
                          //     );
                          //   },
                          // ),
                          BlocConsumer<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            listener: (context, Goldenchakritimerstate) {
                              if (Goldenchakritimerstate
                                  is GoldenchakritimerstateUpdated) {
                                BlocListener<
                                  GetWinAmountCubit,
                                  GetWinAmountState
                                >(
                                  listener: (context, winstate) {
                                    if (winstate is GetWinAmountLoaded) {
                                      setState(() {
                                        isDisabled = true;
                                      });
                                    }
                                  },
                                );
                                if (Goldenchakritimerstate.seconds == 11) {
                                  if (totalGreenImage > mainBalance) {
                                    showLowBalanceDialog(context);
                                    // showDialog(
                                    //   context: context,
                                    //   builder: (BuildContext context) {
                                    //     return AlertDialog(
                                    //       // title: Text("Simple Dialog"),
                                    //       content: Text(
                                    //         "Insufficient Balance...",
                                    //       ),
                                    //       actions: [
                                    //         TextButton(
                                    //           onPressed: () {
                                    //             Navigator.of(
                                    //               context,
                                    //             ).pop(); // Close the dialog
                                    //           },
                                    //           child: Text("Close"),
                                    //         ),
                                    //       ],
                                    //     );
                                    //   },
                                    // );
                                  } else {
                                    if (totalGreenImage >= 5) {
                                      isDisabled ? null : placeBet(2);
                                    } else {
                                      clearAllData();
                                    }
                                  }
                                }
                              }
                              // TODO: implement listener
                            },
                            builder: (context, state) {
                              return BlocBuilder<
                                GoldenChakriTimerCubit,
                                Goldenchakritimerstate
                              >(
                                builder: (context, Goldenchakritimerstate) {
                                  if (Goldenchakritimerstate
                                      is GoldenchakritimerstateUpdated) {
                                    return BlocBuilder<
                                      GoldenChakriWinnerCubit,
                                      GoldenChakriWinnerState
                                    >(
                                      builder: (context, winnerstate) {
                                        if (winnerstate
                                            is GoldenChakriWinnerUpdated) {
                                          getTicketId();
                                          if (Goldenchakritimerstate.seconds ==
                                              54) {
                                            storedWinner = int.parse(
                                              winnerstate.winner.toString(),
                                            );
                                            playChipImageToggle();

                                            try {
                                              if (ticket_id.isNotEmpty) {
                                                context
                                                    .read<GetWinAmountCubit>()
                                                    .initializeWinAmountSocket(
                                                      "$ticket_id",
                                                    );
                                              }
                                            } catch (e) {}
                                          }
                                          if (Goldenchakritimerstate.seconds ==
                                              1) {
                                            String winnerValue =
                                                winnerstate.winner; //

                                            String xvalue = winnerstate.xvalue;

                                            if (winnerValue == "0" ||
                                                winnerValue == "10") {
                                              GoldenWheelState.outerWheelState =
                                                  "Timeline 20";
                                            } else {
                                              GoldenWheelState.outerWheelState =
                                                  "Timeline 1$winnerValue";
                                            }
                                            WidgetsBinding.instance
                                                .addPostFrameCallback((_) {
                                                  playAnimation(
                                                    "Timeline ${winnerValue}",
                                                    "",
                                                  );

                                                  _changeToState1(
                                                    "slider_trigger",
                                                    xvalue,
                                                  );
                                                });
                                          }
                                        }
                                        return RepaintBoundary(
                                          child: Container(
                                            width: width * 0.91,
                                            height: height * 0.91,
                                            child: rive.RiveAnimation.asset(
                                              'assets/goldenchakri/rive/wheel_funtarget.riv',
                                              controllers: [
                                                _controller,
                                                _timeline0,
                                                _timeline1,
                                                _timeline2,
                                                _timeline3,
                                                _timeline4,

                                                _timeline5,
                                                _timeline6,
                                                _timeline7,
                                                _timeline8,
                                                _timeline9,
                                              ],
                                              onInit: _onRiveInit,
                                              // fit: BoxFit.contain,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  }
                                  return RepaintBoundary(
                                    child: Container(
                                      width: width * 0.91,
                                      height: height * 0.91,
                                      child: rive.RiveAnimation.asset(
                                        'assets/goldenchakri/rive/wheel_funtarget.riv',
                                        controllers: [_controller],
                                        onInit: _onRiveInit,
                                        // fit: BoxFit.contain,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: height * 0.178,
                        child: Container(
                          width: width,
                          height: height * 0.43,
                          child: RepaintBoundary(
                            child: Gif(
                              width: double.infinity,
                              height: double.infinity,
                              fit: BoxFit.cover,
                              image: AssetImage(
                                "assets/goldenchakri/gifbg/gifbg.gif",
                              ),
                              controller:
                                  _gifontroller, // if duration and fps is null, original gif fps will be used.
                              // fps: 30,
                              duration: const Duration(milliseconds: 500),
                              autostart: Autostart.loop,
                              placeholder:
                                  (context) => const Text('Loading...'),
                              onFetchCompleted: () {
                                _gifontroller.reset();
                                _gifontroller.forward();
                              },
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.05,
                        right: 0,
                        child: Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/winner.png",
                                width: width * 0.08,
                                // height: height * 0.15,
                              ),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/goldenchakri/Group 263.png",
                                    width: width * 0.203,
                                    // height: height * 0.15,
                                  ),
                                  BlocBuilder<
                                    GetWinAmountCubit,
                                    GetWinAmountState
                                  >(
                                    builder: (context, state) {
                                      if (state is GetWinAmountLoaded) {
                                        return Text(
                                          "${state.winAmount}",
                                          style: TextStyle(
                                            fontFamily: 'Sagona Book',
                                            fontWeight: FontWeight.bold,
                                            fontSize: 18.sp,
                                          ),
                                        );
                                      } else if (state is ZeroAmountLoaded) {
                                        clearAllData1();
                                      }
                                      //  else {
                                      return Text(
                                        "0",
                                        style: TextStyle(
                                          fontFamily: 'Sagona Book',
                                          fontSize: 18.sp,
                                        ),
                                      );
                                      // }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.2,
                        right: 0,
                        child: Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/Last 10 Data.png",
                                width: width * 0.12,
                                // height: height * 0.15,
                              ),
                              // Stack(
                              //   alignment: Alignment.center,
                              //   children: [
                              //     Image.asset(
                              //       "assets/goldenchakri/Group 263.png",
                              //       width: width * 0.2,
                              //       // height: height * 0.15,
                              //     ),
                              //     BlocBuilder<
                              //       Card16Last10dataCubit,
                              //       Card16Last10DataState
                              //     >(
                              //       builder: (context, state) {
                              //         if (state is Card1610DataLoaded) {
                              //           final List<Map<String, dynamic>> data =
                              //               List<Map<String, dynamic>>.from(
                              //                 state.data["data"],
                              //               ).reversed.toList();

                              //           return BlocBuilder<
                              //             GoldenChakriTimerCubit,
                              //             Goldenchakritimerstate
                              //           >(
                              //             builder: (context, Goldenchakritimerstate) {
                              //               if (Goldenchakritimerstate is GoldenchakritimerstateUpdated) {
                              //                 if (Goldenchakritimerstate.seconds > 1 &&
                              //                     Goldenchakritimerstate.seconds < 54) {
                              //                   oldlast10data = data;
                              //                   return Container(
                              //                     width: width * 0.17,
                              //                     child: Row(
                              //                       mainAxisAlignment:
                              //                           MainAxisAlignment
                              //                               .center,
                              //                       children:
                              //                           data.map<Widget>((
                              //                             item,
                              //                           ) {
                              //                             return Row(
                              //                               mainAxisAlignment:
                              //                                   MainAxisAlignment
                              //                                       .spaceBetween,
                              //                               children: [
                              //                                 SizedBox(
                              //                                   width: 2,
                              //                                 ),
                              //                                 Text(
                              //                                   "${item["winner"]}",
                              //                                   style: TextStyle(
                              //                                     fontFamily:
                              //                                         'Sagona Book',
                              //                                     color:
                              //                                         Colors
                              //                                             .black,
                              //                                     fontSize:
                              //                                         15.sp,
                              //                                     fontWeight:
                              //                                         FontWeight
                              //                                             .bold,
                              //                                   ),
                              //                                 ),
                              //                                 SizedBox(
                              //                                   width: 3,
                              //                                 ),
                              //                               ],
                              //                             );
                              //                           }).toList(),
                              //                     ),
                              //                   );
                              //                 }
                              //               }
                              //               return Container(
                              //                 width: width * 0.17,
                              //                 child: Row(
                              //                   mainAxisAlignment:
                              //                       MainAxisAlignment.center,
                              //                   children:
                              //                       oldlast10data.map<Widget>((
                              //                         item,
                              //                       ) {
                              //                         return Row(
                              //                           mainAxisAlignment:
                              //                               MainAxisAlignment
                              //                                   .spaceBetween,
                              //                           children: [
                              //                             SizedBox(width: 2),
                              //                             Text(
                              //                               "${item["winner"]}",
                              //                               style: TextStyle(
                              //                                 fontFamily:
                              //                                     'Sagona Book',
                              //                                 color:
                              //                                     Colors.black,
                              //                                 fontSize: 15.sp,
                              //                                 fontWeight:
                              //                                     FontWeight
                              //                                         .bold,
                              //                               ),
                              //                             ),
                              //                             SizedBox(width: 3),
                              //                           ],
                              //                         );
                              //                       }).toList(),
                              //                 ),
                              //               );
                              //             },
                              //           );
                              //         }
                              //         // Provide a default return widget for cases when the state is not `Card1610DataLoaded`
                              //         return Container(
                              //           width: width * 0.17,
                              //           child: Row(
                              //             mainAxisAlignment:
                              //                 MainAxisAlignment.center,
                              //             children:
                              //                 oldlast10data.map<Widget>((item) {
                              //                   return Row(
                              //                     mainAxisAlignment:
                              //                         MainAxisAlignment
                              //                             .spaceBetween,
                              //                     children: [
                              //                       SizedBox(width: 2),
                              //                       Text(
                              //                         "${item["winner"]}",
                              //                         style: TextStyle(
                              //                           fontFamily:
                              //                               'Sagona Book',
                              //                           color: Colors.black,
                              //                           fontSize: 15.sp,
                              //                           fontWeight:
                              //                               FontWeight.bold,
                              //                         ),
                              //                       ),
                              //                       SizedBox(width: 3),
                              //                     ],
                              //                   );
                              //                 }).toList(),
                              //           ),
                              //         );
                              //       },
                              //     ),
                              //   ],
                              // ),
                              BlocListener<
                                GoldenLast10dataCubit,
                                Goldenlast10dataState
                              >(
                                listener: (context, state) {
                                  if (state
                                      is Goldenlast10dataStateDataLoaded) {
                                    final List<Map<String, dynamic>> data =
                                        List<Map<String, dynamic>>.from(
                                          state.data["data"],
                                        ).reversed.toList();

                                    context
                                        .read<GoldenChakriTimerCubit>()
                                        .stream
                                        .listen((Goldenchakritimerstate) {
                                          if (Goldenchakritimerstate
                                              is GoldenchakritimerstateUpdated) {
                                            if (Goldenchakritimerstate.seconds >
                                                    1 &&
                                                Goldenchakritimerstate.seconds <
                                                    54) {
                                              oldlast10data = data;
                                            }
                                          }
                                        });
                                  }
                                },
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/goldenchakri/Group 263.png",
                                      width: width * 0.2,
                                    ),
                                    Container(
                                      width: width * 0.17,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children:
                                            oldlast10data.map<Widget>((item) {
                                              return Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  SizedBox(width: 2),
                                                  Text(
                                                    "${item["winner"]}",
                                                    style: TextStyle(
                                                      fontFamily: 'Sagona Book',
                                                      color: Colors.black,
                                                      fontSize: 15.sp,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  SizedBox(width: 3),
                                                ],
                                              );
                                            }).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      ///////////////////////////////////////////
                      Positioned(
                        top: height * 0.05,
                        left: 0,
                        child: Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/score.png",
                                width: width * 0.06,
                                // height: height * 0.15,
                              ),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/goldenchakri/Group 263.png",
                                    width: width * 0.22,
                                    // height: height * 0.15,
                                  ),
                                  tempBalance != 0
                                      ? Text(
                                        "${int.parse((savedBalance).toString()).toStringAsFixed(2)}",
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Sagona Book',
                                        ),
                                      )
                                      : BlocBuilder<
                                        BalanceUpdateCubit,
                                        BalanceUpdateState
                                      >(
                                        builder: (context, state) {
                                          if (state is BalanceLoaded) {
                                            // print("print balance ${state.balance}");
                                            mainBalance = int.parse(
                                              state.balance.toString(),
                                            );
                                            return Text(
                                              "${int.parse(state.balance.toString()).toStringAsFixed(2)}",
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            );
                                          }
                                          return Text("");
                                        },
                                      ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        right: 3,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            width: width * 0.08,
                            child: Image.asset(
                              "assets/goldenchakri/exit (1).png",
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 2,
                        left: 3,
                        child: Container(
                          width: width * 0.1,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset("assets/goldenchakri/Take.png"),
                              Text(
                                totalGreenImage > 0 ? "$totalGreenImage" : "",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Positioned(            //////////// old mobile code
                      //   bottom: height * 0.2,
                      //   left: 3,
                      //   child: Row(
                      //     children: [
                      //       GestureDetector(
                      //         onTap: () {
                      //           context
                      //               .read<GetWinAmountCubit>()
                      //               .pressTakeAndClaimAmount("$ticket_id");
                      //           clearAllData(); //
                      //           resetBetData();
                      //         },
                      //         child: Container(
                      //           width: width * 0.15,
                      //           height: height * 0.06,
                      //           child: Stack(
                      //             alignment: Alignment.center,
                      //             children: [
                      //               Image.asset("assets/goldenchakri/Take.png"),
                      //               BlocBuilder<
                      //                 GetWinAmountCubit,
                      //                 GetWinAmountState
                      //               >(
                      //                 builder: (context, state) {
                      //                   if (state is GetWinAmountLoaded) {
                      //                     if (state.winAmount > 0) {
                      //                       isDisabled = true;
                      //                       return AnimatedOpacity(
                      //                         duration: Duration(
                      //                           milliseconds: 200,
                      //                         ),
                      //                         opacity: _isVisible ? 0.8 : 0.1,
                      //                         child: Image.asset(
                      //                           "assets/goldenchakri/takeblink.png",
                      //                           height: 100,
                      //                           width: 100,
                      //                         ),
                      //                       );
                      //                     }
                      //                   }

                      //                   return Container();
                      //                 },
                      //               ),
                      //               Text(
                      //                 "Take",
                      //                 style: TextStyle(
                      //                   color: Colors.white,
                      //                   fontSize: 14.sp,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //       SizedBox(width: width * 0.02),
                      //       GestureDetector(
                      //         onTap: () {
                      //           if (CheckBetPlace.is_betPlace) {
                      //           } else {
                      //             _stopBetOKBlinker();
                      //             clearAllData();
                      //           }

                      //           // stopChipImageToggle();
                      //         },
                      //         child: Container(
                      //           width: width * 0.12,
                      //           child: Stack(
                      //             alignment: Alignment.center,
                      //             children: [
                      //               Image.asset(
                      //                 "assets/goldenchakri/CancelBet.png",
                      //               ),
                      //               Text(
                      //                 "Cancel Bet",
                      //                 style: TextStyle(
                      //                   color: Colors.white,
                      //                   fontSize: 11.sp,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),

                      //below code added from windows code
                      BlocListener<GetWinAmountCubit, GetWinAmountState>(
                        listener: (context, wstate) {
                          if (wstate is GetWinAmountLoaded) {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = false;
                              BetokButtonDisable.is_betok_button_disable = true;
                            });
                          } else {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = true;
                              BetokButtonDisable.is_betok_button_disable =
                                  false;
                            });
                          }
                          if (wstate is GetWinAmountInitial) {
                            setState(() {
                              TakeButtonDisable.is_takeButtonDisable = true;
                              BetokButtonDisable.is_betok_button_disable =
                                  false;
                            });
                          }
                        },
                        child: RawKeyboardListener(
                          focusNode:
                              _keyboardFocusNode, // This will ensure key events are detected
                          autofocus: true,
                          onKey: (RawKeyEvent event) {
                            if (event is RawKeyDownEvent) {
                              if (event.logicalKey ==
                                  LogicalKeyboardKey.enter) {
                                // print("============ bet ok enter pressed ======");
                                BetokButtonDisable.is_betok_button_disable ==
                                        true
                                    ? null
                                    : onBetPressed();
                              } else if (event.logicalKey ==
                                  LogicalKeyboardKey.space) {
                                if (TakeButtonDisable.is_takeButtonDisable ==
                                    false) {
                                  context
                                      .read<GetWinAmountCubit>()
                                      .pressTakeAndClaimAmount("$ticket_id");
                                  clearAllData();

                                  resetBetData();
                                }
                              }
                            }
                          },
                          child: Stack(
                            children: [
                              // Bet OK Button (Enter Key)
                              Positioned(
                                bottom: height * 0.21,
                                right: 0,
                                child: GestureDetector(
                                  onTap:
                                      BetokButtonDisable
                                                  .is_betok_button_disable ==
                                              true
                                          ? null
                                          : onBetPressed,
                                  child: Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.1,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        AnimatedOpacity(
                                          duration: Duration(milliseconds: 100),
                                          opacity: _betokvisible ? 1.0 : 0.5,
                                          child: Image.asset(
                                            "assets/goldenchakri/BetOk.png",
                                          ),
                                        ),
                                        Text(
                                          "Bet Ok",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 12.sp,
                                            fontFamily: 'Sagona Book',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              // Take Button (Space Key)
                              Positioned(
                                bottom:
                                    TakeButtonDisable.is_takeButtonDisable ==
                                            false
                                        ? height * 0.09
                                        : height * 0.2,
                                left: 3,
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        if (TakeButtonDisable
                                                .is_takeButtonDisable ==
                                            false) {
                                          context
                                              .read<GetWinAmountCubit>()
                                              .pressTakeAndClaimAmount(
                                                "$ticket_id",
                                              );
                                          clearAllData();
                                          resetBetData();
                                        }
                                      },
                                      child: Container(
                                        width: width * 0.1,
                                        // height: height * 0.06,
                                        // color: Colors.red,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/goldenchakri/Take.png",
                                            ),
                                            BlocBuilder<
                                              GetWinAmountCubit,
                                              GetWinAmountState
                                            >(
                                              builder: (context, state) {
                                                if (state
                                                        is GetWinAmountLoaded &&
                                                    state.winAmount > 0) {
                                                  isDisabled = true;
                                                  return AnimatedOpacity(
                                                    duration: Duration(
                                                      milliseconds: 200,
                                                    ),
                                                    opacity:
                                                        _isVisible ? 0.8 : 0.1,
                                                    child: Image.asset(
                                                      "assets/goldenchakri/takeblink.png",
                                                      height: 100,
                                                      width: 100,
                                                    ),
                                                  );
                                                }
                                                return Container();
                                              },
                                            ),
                                            Text(
                                              "Take",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: width * 0.02),
                                    GestureDetector(
                                      onTap: () {
                                        if (CheckBetPlace.is_betPlace ||
                                            isDisabled) {
                                        } else {
                                          _stopBetOKBlinker();
                                          clearAllData();
                                        }
                                      },
                                      child: Container(
                                        width: width * 0.12,
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            Image.asset(
                                              "assets/goldenchakri/CancelBet.png",
                                            ),
                                            Text(
                                              "Cancel Bet",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12.sp,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: height * 0.2,
                        right: width * 0.12,
                        child: Row(
                          children: [
                            SizedBox(width: width * 0.02),
                            GestureDetector(
                              onTap: () {
                                SoundManager.playCoin();
                                Addorcancelbet.value = false;
                                Addorcancelbet.key = "clear";
                              },
                              child: Container(
                                width: width * 0.12,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Image.asset(
                                      "assets/goldenchakri/CancelBet.png",
                                    ),
                                    Text(
                                      "Cancel Specific Bet",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.02),
                            // GestureDetector(
                            //   onTap: () {
                            //     SoundManager.playCoin();
                            //     if (totalGreenImage > mainBalance) {
                            //       showDialog(
                            //         context: context,
                            //         builder: (BuildContext context) {
                            //           return AlertDialog(
                            //             // title: Text("Simple Dialog"),
                            //             content: Text(
                            //               "Insufficient Balance...",
                            //             ),
                            //             actions: [
                            //               TextButton(
                            //                 onPressed: () {
                            //                   Navigator.of(
                            //                     context,
                            //                   ).pop(); // Close the dialog
                            //                 },
                            //                 child: Text("Close"),
                            //               ),
                            //             ],
                            //           );
                            //         },
                            //       );
                            //     } else {
                            //       if (totalGreenImage > 5) {
                            //         placeBet(1);
                            //       }
                            //     }
                            //   },
                            //   child: Container(
                            //     width: width * 0.12,
                            //     child: Stack(
                            //       alignment: Alignment.center,
                            //       children: [
                            //         AnimatedOpacity(
                            //           duration: Duration(milliseconds: 100),
                            //           opacity: _betokvisible ? 1.0 : 0.5,
                            //           child: Image.asset(
                            //             "assets/goldenchakri/Take.png",
                            //           ),
                            //         ),

                            //         Text(
                            //           "Bet Ok",
                            //           style: TextStyle(
                            //             color: Colors.white,
                            //             fontSize: 14.sp,
                            //             fontFamily: 'Sagona Book',
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      // : Positioned(
                      //   bottom: height * 0.42,
                      //   right: 0,
                      //   child: Row(
                      //     children: [
                      //       // SizedBox(
                      //       //   width: width * 0.05,
                      //       // ),
                      //       Container(
                      //         width: width * 0.2,
                      //         child: Stack(
                      //           alignment: Alignment.center,
                      //           children: [
                      //             Image.asset(
                      //               "assets/goldenchakri/CancelBet.png",
                      //             ),
                      //             SizedBox(
                      //               width:
                      //                   MediaQuery.of(context).size.width *
                      //                   0.12,
                      //               child: TextFormField(
                      //                 // focusNode: _usernameFocusNode,
                      //                 onFieldSubmitted: (value) {
                      //                   context
                      //                       .read<BalanceUpdateCubit>()
                      //                       .initializeBalanceSocket();

                      //                   // context
                      //                   //     .read<ClaimTicketCubit>()
                      //                   //     .initializeClaimTicketSocket(
                      //                   //       context,
                      //                   //       _barcodeController.text,
                      //                   //       width,
                      //                   //       height,
                      //                   //       "Fun Target",
                      //                   //       3,
                      //                   //     );

                      //                   setState(() {
                      //                     _barcodeController.text = "";
                      //                   });
                      //                 },
                      //                 textAlign: TextAlign.center,
                      //                 style: TextStyle(
                      //                   fontWeight: FontWeight.normal,
                      //                   color: Colors.white,
                      //                 ),
                      //                 controller: _barcodeController,
                      //                 decoration: _inputDecoration(
                      //                   'CLAIM',
                      //                 ), //
                      //                 validator:
                      //                     (value) =>
                      //                         value!.isEmpty
                      //                             ? 'claim ticket'
                      //                             : null,
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //       GestureDetector(
                      //         onTap: () {
                      //           if (totalGreenImage > mainBalance) {
                      //             showDialog(
                      //               context: context,
                      //               builder: (BuildContext context) {
                      //                 return AlertDialog(
                      //                   // title: Text("Simple Dialog"),
                      //                   content: Text(
                      //                     "Insufficient Balance...",
                      //                   ),
                      //                   actions: [
                      //                     TextButton(
                      //                       onPressed: () {
                      //                         Navigator.of(
                      //                           context,
                      //                         ).pop(); // Close the dialog
                      //                       },
                      //                       child: Text("Close"),
                      //                     ),
                      //                   ],
                      //                 );
                      //               },
                      //             );
                      //           } else {
                      //             if (totalGreenImage > 0) {
                      //               placeBet();
                      //             }
                      //           }
                      //         },
                      //         child: Container(
                      //           width: width * 0.12,
                      //           child: Stack(
                      //             alignment: Alignment.center,
                      //             children: [
                      //               Image.asset(
                      //                 "assets/goldenchakri/Take.png",
                      //               ),
                      //               Text(
                      //                 "Bet Ok",
                      //                 style: TextStyle(
                      //                   color: Colors.white,
                      //                   fontSize: 13.sp,
                      //                 ),
                      //               ),
                      //             ],
                      //           ),
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      Positioned(
                        bottom: 0,
                        left: width * 0.2,
                        // right: 0,
                        child: Container(
                          width: width * 0.6,
                          height: height * 0.04,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Image.asset("assets/goldenchakri/RectBox1.png"),
                              BlocBuilder<
                                GoldenChakriTimerCubit,
                                Goldenchakritimerstate
                              >(
                                builder: (context, state) {
                                  if (state is GoldenchakritimerstateUpdated) {
                                    if (state.seconds < 11) {
                                      return Text(
                                        "Betting Time Is Over!",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.sp,
                                          fontFamily: 'Sagona Book',
                                        ),
                                      );
                                    }
                                    if ((state.seconds > 11 &&
                                        state.seconds < 53)) {
                                      return BlocBuilder<
                                        GetWinAmountCubit,
                                        GetWinAmountState
                                      >(
                                        builder: (context, winstate) {
                                          if (winstate is GetWinAmountLoaded) {
                                            return Text(
                                              "Congratulations!!! You Win",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.sp,
                                                color: Colors.red,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            );
                                          } else if (CheckBetPlace
                                                  .is_betPlace ==
                                              true) {
                                            return Text(
                                              "Bet Placed Successfully...!",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12.sp,
                                                color: Colors.red,
                                                fontFamily: 'Sagona Book',
                                              ),
                                            );
                                          }
                                          return Text(
                                            "Please Bet To Start Game. Minimum Bet=5",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.sp,
                                              fontFamily: 'Sagona Book',
                                            ),
                                          );
                                        },
                                      );
                                    }
                                  }
                                  return Text(
                                    "Please Bet To Start Game. Minimum Bet=5",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                      fontFamily: 'Sagona Book',
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      Positioned(
                        top: height * 0.22,
                        left: 0,
                        child: Container(
                          child: AnimatedOpacity(
                            duration: Duration(milliseconds: 200),
                            opacity: _visibleTimeBlinker ? 1.0 : 0.5,
                            child: Image.asset(
                              'assets/goldenchakri/Timer-glow.png',
                              width: width * 0.24,
                              // height: 150,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.2,
                        left: 0,
                        child: Container(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Image.asset(
                                "assets/goldenchakri/time.png",
                                width: width * 0.06,

                                // height: height * 0.15,
                              ),

                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  Image.asset(
                                    "assets/goldenchakri/Group 263.png",
                                    width: width * 0.22,
                                    // height: height * 0.15,
                                  ),

                                  BlocBuilder<
                                    GoldenChakriTimerCubit,
                                    Goldenchakritimerstate
                                  >(
                                    builder: (context, state) {
                                      if (state
                                          is GoldenchakritimerstateUpdated) {
                                        if (state.seconds == 16) {
                                          _startTimerBlinker();
                                          Future.delayed(
                                            Duration(seconds: 6),
                                          ).then((_) {
                                            _stopTimerBlinker();
                                          });
                                        }
                                        if (state.seconds == 11) {
                                          stopChipImageToggle();
                                        }
                                        if (state.seconds == 51) {}
                                        if (state.seconds == 56) {
                                          SoundManager.playWin();
                                          playWheelPointerImageToggle();
                                        }
                                        if (state.seconds == 4) {
                                          stopWheelPointerImageToggle();
                                        }
                                        if (state.seconds == 50) {
                                          // Remove the delay and ensure clean start
                                          SoundManager.playTimer();
                                        }
                                        if (state.seconds == 10) {
                                          // Ensure immediate stop
                                          SoundManager.stopTimer();
                                        }

                                        if (state.seconds == 1) {
                                          // SoundManager.playSound();
                                          context
                                              .read<AuthCubit>()
                                              .getLast10ResultForGoldenChakri();
                                        }

                                        int minutes = state.seconds ~/ 60;
                                        int seconds = state.seconds % 60;

                                        String formattedTime =
                                            "$minutes:${seconds.toString().padLeft(2, '0')}";

                                        return Text(
                                          formattedTime,
                                          style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: 'DS-Digital',
                                          ),
                                        );
                                      }
                                      return Text("");
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Positioned(
                      //   bottom: height * 0.05,
                      //   left: 0,
                      //   right: 0,
                      //   child: MultiBlocListener(
                      //     listeners: [
                      //       BlocListener<GoldenChakriTimerCubit, Goldenchakritimerstate>(
                      //         listener: (context, state) {
                      //           if (state is GoldenchakritimerstateUpdated) {
                      //             if (state.seconds == 53) {
                      //               setState(() {
                      //                 isDisabled = true;
                      //               });
                      //             } else if (state.seconds <= 11 ||
                      //                 state.seconds >= 52) {
                      //               setState(() {
                      //                 isDisabled = true;
                      //               });
                      //             } else {
                      //               setState(() {
                      //                 isDisabled = false;
                      //               });
                      //             }
                      //           }
                      //         },
                      //       ),
                      //       BlocListener<GetWinAmountCubit, GetWinAmountState>(
                      //         listener: (context, state) {
                      //           if (state is ZeroAmountLoaded) {
                      //             clearAllData1();
                      //           } else if (state is GetWinAmountLoaded) {
                      //             setState(() {
                      //               isDisabled = true; //
                      //             });
                      //           }
                      //         },
                      //       ),
                      //     ],
                      //     child: RawKeyboardListener(
                      //       focusNode: FocusNode(),
                      //       autofocus: true,
                      //       onKey: _handleKeyboardInput,
                      //       child: Container(
                      //         child: Row(
                      //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //           children: List.generate(10, (index) {
                      //             final chipNumber = index == 9 ? 0 : index + 1;
                      //             final greenImage = _getGreenImageForChip(
                      //               chipNumber,
                      //             );

                      //             return addChip(
                      //               event:
                      //                   (isDisabled || CheckBetPlace.is_betPlace)
                      //                       ? (_) {}
                      //                       : (event) => _handleChipEvent(
                      //                         event,
                      //                         chipNumber,
                      //                         greenImage,
                      //                       ),
                      //               width: width,
                      //               height: height,
                      //               placedValue: greenImage,
                      //               chipNumber: chipNumber,
                      //             );
                      //           }),
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      Positioned(
                        bottom: height * 0.05,
                        left: 0,
                        right: 0,
                        child: MultiBlocListener(
                          listeners: [
                            BlocListener<
                              GoldenChakriTimerCubit,
                              Goldenchakritimerstate
                            >(
                              listener: (context, state) {
                                if (state is GoldenchakritimerstateUpdated) {
                                  if (state.seconds == 53) {
                                    setState(() {
                                      isDisabled = true;
                                    });
                                  } else if (state.seconds <= 11 ||
                                      state.seconds >= 52) {
                                    setState(() {
                                      isDisabled = true;
                                    });
                                  } else {
                                    setState(() {
                                      isDisabled = false;
                                    });
                                  }
                                }
                              },
                            ),
                            BlocListener<GetWinAmountCubit, GetWinAmountState>(
                              listener: (context, state) {
                                if (state is ZeroAmountLoaded) {
                                  clearAllData1();
                                } else if (state is GetWinAmountLoaded) {
                                  setState(() {
                                    isDisabled = true;

                                    // currentSelectedChipNumber = 0;
                                  });
                                }
                              },
                            ),
                          ],
                          child:
                              isDisabled || CheckBetPlace.is_betPlace
                                  ? Container(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: List.generate(10, (index) {
                                        final chipNumber =
                                            index == 9 ? 0 : index + 1;
                                        final greenImage =
                                            _getGreenImageForChip(chipNumber);

                                        return addChip(
                                          event: (_) {},
                                          width: width,
                                          height: height,
                                          placedValue: greenImage,
                                          chipNumber: chipNumber,
                                        );
                                      }),
                                    ),
                                  )
                                  : RawKeyboardListener(
                                    focusNode: FocusNode(),
                                    autofocus: true,
                                    onKey: _handleKeyboardInput,
                                    child: Container(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: List.generate(10, (index) {
                                          final chipNumber =
                                              index == 9 ? 0 : index + 1;
                                          final greenImage =
                                              _getGreenImageForChip(chipNumber);

                                          return addChip(
                                            event:
                                                (event) => _handleChipEvent(
                                                  event,
                                                  chipNumber,
                                                  greenImage,
                                                ),
                                            width: width,
                                            height: height,
                                            placedValue: greenImage,
                                            chipNumber: chipNumber,
                                          );
                                        }),
                                      ),
                                    ),
                                  ),
                        ),
                      ),

                      Positioned(
                        top: height * 0.4,
                        right: 0,
                        child: Container(
                          width: width * 0.25,
                          height: height * 0.06,
                          decoration: BoxDecoration(
                            color: Color(0xFFd5c468).withOpacity(0.6),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20), // Top-left corner
                              bottomLeft: Radius.circular(
                                20,
                              ), // Bottom-left corner
                            ),
                          ),
                          child: BlocBuilder<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            builder: (context, state) {
                              if (state is GoldenchakritimerstateUpdated) {
                                if (state.seconds < 11) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 100.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 500.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 1000.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 5000.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                if (state.seconds < 60) {
                                  return BlocBuilder<
                                    GetWinAmountCubit,
                                    GetWinAmountState
                                  >(
                                    builder: (context, winstate) {
                                      if (winstate is GetWinAmountLoaded) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 100.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 500.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 1000.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 5000.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip100",
                                                          100,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 100
                                                  ? "assets/goldenchakri/chip 100100.png"
                                                  : "assets/goldenchakri/chip 100.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip500",
                                                          500,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 500
                                                  ? "assets/goldenchakri/chip 500500.png"
                                                  : "assets/goldenchakri/chip 500.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: //
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip1000",
                                                          1000,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 1000
                                                  ? "assets/goldenchakri/chip 10001000.png"
                                                  : "assets/goldenchakri/chip 1000.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip5000",
                                                          5000,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 5000
                                                  ? "assets/goldenchakri/chip 50005.png"
                                                  : "assets/goldenchakri/chip 5000.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              }
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip100", 100),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 100.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip500", 500),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 500.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: //
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip1000", 1000),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 1000.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip5000", 5000),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 5000.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                      Positioned(
                        top: height * 0.4,
                        left: 0,
                        child: Container(
                          width: width * 0.25,
                          height: height * 0.06,
                          decoration: BoxDecoration(
                            color: Color(0xFFd5c468).withOpacity(0.6),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(30), // Top-left corner
                              bottomRight: Radius.circular(
                                30,
                              ), // Bottom-left corner
                            ),
                          ),
                          child: BlocBuilder<
                            GoldenChakriTimerCubit,
                            Goldenchakritimerstate
                          >(
                            builder: (context, state) {
                              if (state is GoldenchakritimerstateUpdated) {
                                if (state.seconds < 11) {
                                  return Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceAround,
                                    children: [
                                      GestureDetector(
                                        behavior: HitTestBehavior.opaque,
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 1.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 5.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 10.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {},
                                        child: Image.asset(
                                          "assets/goldenchakri/chip 50.png",
                                          width: width * 0.05,
                                        ),
                                      ),
                                    ],
                                  );
                                }
                                if (state.seconds < 60) {
                                  return BlocBuilder<
                                    GetWinAmountCubit,
                                    GetWinAmountState
                                  >(
                                    builder: (context, winstate) {
                                      if (winstate is GetWinAmountLoaded) {
                                        return Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          children: [
                                            GestureDetector(
                                              behavior: HitTestBehavior.opaque,
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 1.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 5.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 10.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                            GestureDetector(
                                              onTap: () {},
                                              child: Image.asset(
                                                "assets/goldenchakri/chip 50.png",
                                                width: width * 0.05,
                                              ),
                                            ),
                                          ],
                                        );
                                      }
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTap:
                                                () => //
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap("chip1", 1),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 1
                                                  ? "assets/goldenchakri/chip 11.png"
                                                  : "assets/goldenchakri/chip 1.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap("chip5", 5),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 5
                                                  ? "assets/goldenchakri/chip 55.png"
                                                  : "assets/goldenchakri/chip 5.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip10",
                                                          10,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 10
                                                  ? "assets/goldenchakri/chip 1010.png"
                                                  : "assets/goldenchakri/chip 10.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap:
                                                () =>
                                                    (isDisabled ||
                                                            CheckBetPlace
                                                                    .is_betPlace ==
                                                                true)
                                                        ? null
                                                        : onChipTap(
                                                          "chip50",
                                                          50,
                                                        ),
                                            child: Image.asset(
                                              currentSelectedChipNumber == 50
                                                  ? "assets/goldenchakri/chip 5050.png"
                                                  : "assets/goldenchakri/chip 50.png",
                                              width: width * 0.05,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  );
                                }
                              }
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.opaque,
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip1", 1),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 1.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip5", 5),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 5.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip10", 10),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 10.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        () =>
                                            (isDisabled ||
                                                    CheckBetPlace.is_betPlace ==
                                                        true)
                                                ? null
                                                : onChipTap("chip50", 50),
                                    child: Image.asset(
                                      "assets/goldenchakri/chip 50.png",
                                      width: width * 0.05,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),

                      // Positioned(
                      //   top: height * 0.65,
                      //   right: width * 0.29,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      ///////////////// start from here //////////////////
                      // Positioned(
                      //   top: height * 0.5,
                      //   right: width * 0.4,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.53,
                      //   right: width * 0.2,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.52,
                      //   right: width * 0.12,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // ///////////////////// left stars /////////////////////
                      // Positioned(
                      //   top: height * 0.53,
                      //   left: width * 0.2,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.52,
                      //   left: width * 0.12,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.5,
                      //   left: width * 0.04,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // /////////////////////////////////////////////////////
                      // Positioned(
                      //   top: height * 0.5,
                      //   right: width * 0.04,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.48,
                      //   right: width * 0.42,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),
                      // Positioned(
                      //   top: height * 0.5,
                      //   right: width * 0.45,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),
                      // Positioned(
                      //   top: height * 0.45,
                      //   right: width * 0.5,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // // Positioned(
                      // //   top: height * 0.55,
                      // //   right: width * 0.5,
                      // //   child: AnimatedOpacity(
                      // //     duration: Duration(milliseconds: 500),
                      // //     opacity: _opacity,
                      // //     child: Image.asset(starImage, width: 80, height: 80),
                      // //   ),
                      // // ),
                      // Positioned(
                      //   top: height * 0.4,
                      //   right: width * 0.27,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),
                      // Positioned(
                      //   top: height * 0.49,
                      //   right: width * 0.27,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),
                      // Positioned(
                      //   top: height * 0.44,
                      //   left: width * 0.3,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.5,
                      //   right: width * 0.4,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      // Positioned(
                      //   top: height * 0.45,
                      //   right: width * 0.35,
                      //   child: AnimatedOpacity(
                      //     duration: Duration(milliseconds: 500),
                      //     opacity: _opacity,
                      //     child: Image.asset(starImage, width: 80, height: 80),
                      //   ),
                      // ),

                      ////////////////////// end here
                    ],
                  ),
                ),
                // Positioned(
                //   top: height * 0.19,
                //   left: width * 0.39,
                //   child: Container(
                //     width: width * 0.255,
                //     height: height * 0.259, // Ensure height is set

                //     child: Transform(
                //       alignment: Alignment.center,
                //       transform:
                //           Matrix4.identity()
                //             ..setEntry(2, 1, 0.0001)
                //             ..rotateX(-0.7),
                //       child: rive.RiveAnimation.asset(
                //         'assets/goldenchakri/rive/slider_funtarget.riv',
                //         controllers: [_circularController],
                //         fit: BoxFit.contain,
                //       ),
                //     ),
                //   ),
                // ),
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: width * 0.1,
                    // height: height * 0.4,
                    child: AnimatedSwitcher(
                      duration: Duration(milliseconds: 100),
                      child: Image.asset(
                        fit: BoxFit.cover,
                        _wheelTimertoggle
                            ? "assets/goldenchakri/wheelpointer.png"
                            : "assets/goldenchakri/wheelpointer1.png",
                        key: ValueKey<bool>(
                          _wheelTimertoggle,
                        ), // Ensures smooth transition
                        height: height * 0.1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  Widget addChip({
    required PointerDownEventListener event,
    required double width,
    required double height,
    required int placedValue,
    required int chipNumber,
  }) {
    
    return Listener(
      onPointerDown: event,
      child: Container(
        width: width * 0.08,
        height: height * 0.14,
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset("assets/goldenchakri/bet.png"),
                Text(
                  placedValue == 0 ? "" : "$placedValue",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Sagona Book',
                  ),
                ),
              ],
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                // Image.asset(
                //   height: height * 0.09,
                //   placedValue > 0c
                //       ? "assets/goldenchakri/Buttons_10.png"
                //       : "assets/goldenchakri/Buttons_9.png",
                // ),
                storedWinner == chipNumber
                    ? AnimatedSwitcher(
                      duration: Duration(milliseconds: 100),
                      child: Image.asset(
                        _toggle
                            ? "assets/goldenchakri/Buttons_9.png"
                            : "assets/goldenchakri/Buttons_10.png",
                        key: ValueKey<bool>(
                          _toggle,
                        ), // Ensures smooth transition
                        height: height * 0.09,
                      ),
                    )
                    : Image.asset(
                      height: height * 0.09,
                      placedValue > 0
                          ? "assets/goldenchakri/Buttons_10.png"
                          : "assets/goldenchakri/Buttons_9.png",
                    ),

                Text(
                  "$chipNumber",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Sagona Book',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: Colors.white.withValues(alpha: 0.9),
        fontWeight: FontWeight.bold,
        fontSize: 12.sp,
        fontFamily: 'Sagona Book',
      ),
      border: InputBorder.none,
      // filled: true,
      // // fillColor: const Color(0xFFF5FCF9),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12.0),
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

  void handleKeyPress(int number, int greenImage) {
    SoundManager.playCoin();
    setState(() {
      switch (number) {
        case 0:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage0 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "0",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 1:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage1 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "1",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 2:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage2 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "2",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 3:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage3 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "3",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 4:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage4 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "4",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 5:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage5 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "5",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 6:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage6 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "6",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 7:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage7 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "7",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 8:
          greenImage8 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "8",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
        case 9:
          tempBalance = currentSelectedChipNumber;
          savedBalance = savedBalance - tempBalance;
          greenImage9 += currentSelectedChipNumber;
          context.read<AuthCubit>().increaseCurrentLoadFunction(
            "9",
            currentSelectedChipNumber,
            Addorcancelbet.key,
            Addorcancelbet.value,
          );
          break;
      }
      countFinalResult();
    });
  }

  void _handleKeyboardInput(RawKeyEvent event) {
    SoundManager.playCoin();
    if (event is! RawKeyDownEvent || isDisabled || CheckBetPlace.is_betPlace)
      return;

    final keyMap = {
      LogicalKeyboardKey.digit0: 0,
      LogicalKeyboardKey.digit1: 1,
      LogicalKeyboardKey.digit2: 2,
      LogicalKeyboardKey.digit3: 3,
      LogicalKeyboardKey.digit4: 4,
      LogicalKeyboardKey.digit5: 5,
      LogicalKeyboardKey.digit6: 6,
      LogicalKeyboardKey.digit7: 7,
      LogicalKeyboardKey.digit8: 8,
      LogicalKeyboardKey.digit9: 9,
      LogicalKeyboardKey.numpad0: 0,
      LogicalKeyboardKey.numpad1: 1,
      LogicalKeyboardKey.numpad2: 2,
      LogicalKeyboardKey.numpad3: 3,
      LogicalKeyboardKey.numpad4: 4,
      LogicalKeyboardKey.numpad5: 5,
      LogicalKeyboardKey.numpad6: 6,
      LogicalKeyboardKey.numpad7: 7,
      LogicalKeyboardKey.numpad8: 8,
      LogicalKeyboardKey.numpad9: 9,
    };

    if (keyMap.containsKey(event.logicalKey)) {
      final number = keyMap[event.logicalKey]!;
      handleKeyPress(number, _getGreenImageForChip(number));
    }
  }

  void _handleChipEvent(
    PointerDownEvent event,
    int chipNumber,
    int greenImage,
  ) {
    SoundManager.playCoin();
      
    if (isDisabled) {
      return;
    }

    if (event.buttons == kPrimaryMouseButton) {
      // print("------------------ hitted ----------------");
      resetPrevData();
      SoundManager.playCoin();
      const int maxBetPerChip = 5000;
      // Calculate what the new bet amount would be
      final int newBetAmount =
          Addorcancelbet.value ? greenImage + currentSelectedChipNumber : 0;

      if (newBetAmount > savedBalance) {
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text('Maximum bet of '),
        //     duration: Duration(seconds: 2),
        //   ),
        // );

        return;
      }

      // Check if new bet would exceed max bet
      if (newBetAmount > maxBetPerChip) {
        // Optional: Show a message to user that max bet is reached
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(
        //     content: Text(
        //       'Maximum bet of $maxBetPerChip reached for this chip',
        //     ),
        //     duration: Duration(seconds: 2),
        //   ),
        // );
        return;
      }

      setState(() {
        storedWinner = null;
        tempBalance = currentSelectedChipNumber;

        if (Addorcancelbet.value == true) {
          _updateGreenImage(chipNumber, newBetAmount);
        } else {
          _updateGreenImage(chipNumber, 0);
        }

        context.read<AuthCubit>().increaseCurrentLoadFunction(
          chipNumber.toString(),
          currentSelectedChipNumber,
          Addorcancelbet.key,
          Addorcancelbet.value,
        );

        if (Addorcancelbet.value == false && greenImage > 0) {
          savedBalance = savedBalance + greenImage;
        }
        if (Addorcancelbet.value == true) {
          savedBalance = savedBalance - tempBalance;
        }
        countFinalResult();
      });
    } else if (event.buttons == kSecondaryMouseButton) {
      // print("====================== button pressed down");
      SoundManager.playCoin();

      setState(() {
        if (greenImage > 0) {
          if (Addorcancelbet.value == true) {
            savedBalance = savedBalance + tempBalance;
          }
        }
        if (greenImage > 0) {
          _updateGreenImage(
            chipNumber,
            greenImage - currentSelectedChipNumber < 0
                ? 0
                : greenImage - currentSelectedChipNumber,
          );
          countFinalResult();
        }
        if (greenImage <= 0) {
          _updateGreenImage(chipNumber, 0);
        }
      });
    }

    SoundManager.playCoin();
  }

  // void _handleChipEvent(
  //   PointerDownEvent event,
  //   int chipNumber,
  //   int greenImage,
  // ) {
  //   SoundManager.playCoin();

  //   if (isDisabled) {
  //   } else if (event.buttons == kPrimaryMouseButton) {
  //     setState(() {
  //       storedWinner = null;
  //       tempBalance = currentSelectedChipNumber;

  //       if (Addorcancelbet.value == true) {
  //         _updateGreenImage(chipNumber, greenImage + currentSelectedChipNumber);
  //       } else {
  //         _updateGreenImage(chipNumber, 0);
  //       }

  //       context.read<AuthCubit>().increaseCurrentLoadFunction(
  //         chipNumber.toString(),
  //         currentSelectedChipNumber,
  //         Addorcancelbet.key,
  //         Addorcancelbet.value,
  //       );

  //       if (Addorcancelbet.value == false && greenImage > 0) {
  //         savedBalance = savedBalance + greenImage;
  //       }
  //       if (Addorcancelbet.value == true) {
  //         savedBalance = savedBalance - tempBalance;
  //       }
  //       countFinalResult();
  //     });
  //   } else if (event.buttons == kSecondaryMouseButton) {
  //     setState(() {
  //       if (greenImage > 0) {
  //         _updateGreenImage(chipNumber, greenImage - currentSelectedChipNumber);
  //         countFinalResult();
  //       }
  //       if (greenImage <= 0) {
  //         _updateGreenImage(chipNumber, 0);
  //       }
  //     });
  //   }
  // }

  int _getGreenImageForChip(int chipNumber) {
    switch (chipNumber) {
      case 0:
        return greenImage0;
      case 1:
        return greenImage1;
      case 2:
        return greenImage2;
      case 3:
        return greenImage3;
      case 4:
        return greenImage4;
      case 5:
        return greenImage5;
      case 6:
        return greenImage6;
      case 7:
        return greenImage7;
      case 8:
        return greenImage8;
      case 9:
        return greenImage9;
      default:
        return 0;
    }
  }

  void _updateGreenImage(int chipNumber, int value) {
    switch (chipNumber) {
      case 0:
        greenImage0 = value;
        break;
      case 1:
        greenImage1 = value;
        break;
      case 2:
        greenImage2 = value;
        break;
      case 3:
        greenImage3 = value;
        break;
      case 4:
        greenImage4 = value;
        break;
      case 5:
        greenImage5 = value;
        break;
      case 6:
        greenImage6 = value;
        break;
      case 7:
        greenImage7 = value;
        break;
      case 8:
        greenImage8 = value;
        break;
      case 9:
        greenImage9 = value;
        break;
    }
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
                                            GoldenCountersaleNettotpayCubit
                                          >()
                                          .initializeCounterSaleNettoPaySocket(
                                            currentDate,
                                            currentDate,
                                            4,
                                          );

                                      goldenshowAccountPopup(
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
                                        .getLast10GoldenBets(
                                          context,
                                          screenwidth,
                                          screenheight,
                                          4,
                                          "Fun Target",
                                        );
                                  },
                                  child: Text("Reprint"),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    tabvalue = 3;
                                    context
                                        .read<AuthCubit>()
                                        .getCurrentDrawTickets(4);

                                    goldencancelDialog(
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
                                        .read<GoldenGetAndViewResultCubit>()
                                        .initializeGetResultsSocket(
                                          newSelectedDate,
                                          4,
                                        );
                                  },
                                  child: Text("Result"),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              context.read<AuthCubit>().getLast10ResultGolden();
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
                      GoldenResultDialog(gameid: 4),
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

  // void handleKeyPress(int number, int greenImage) {
  //   SoundManager.playCoin();
  //   setState(() {
  //     switch (number) {
  //       case 0:
  //         greenImage0 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "0",
  //           greenImage0,
  //         );
  //         break;
  //       case 1:
  //         greenImage1 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "1",
  //           greenImage1,
  //         );
  //         break;
  //       case 2:
  //         greenImage2 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "2",
  //           greenImage2,
  //         );
  //         break;
  //       case 3:
  //         greenImage3 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "3",
  //           greenImage3,
  //         );
  //         break;
  //       case 4:
  //         greenImage4 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "4",
  //           greenImage4,
  //         );
  //         break;
  //       case 5:
  //         greenImage5 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "5",
  //           greenImage5,
  //         );
  //         break;
  //       case 6:
  //         greenImage6 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "6",
  //           greenImage6,
  //         );
  //         break;
  //       case 7:
  //         greenImage7 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "7",
  //           greenImage7,
  //         );
  //         break;
  //       case 8:
  //         greenImage8 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "8",
  //           greenImage8,
  //         );
  //         break;
  //       case 9:
  //         greenImage9 += currentSelectedChipNumber;
  //         context.read<AuthCubit>().increaseCurrentLoadFunction(
  //           "9",
  //           greenImage9,
  //         );
  //         break;
  //     }
  //     countFinalResult();
  //   });
  // }
}

int? storedWinner;
bool isDisabled = false;
