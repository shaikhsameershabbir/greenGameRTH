import 'dart:io';

import 'package:diamond/features/card12/card12game/cardgamecubits/car12claimticket/card12_claim_ticket_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersale_nettopay_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12drawtime/card12_draw_time_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12timer/card12timer_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12viewresult/card12_view_result_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/cubit/card12_last10data_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/car16claimticket/card16_claim_ticket_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card10drawtime/card16_draw_time_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card16counternettopay/card16_countersale_nettopay_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card16timer/card16timer_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card16viewresult/card16_view_result_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/card16winner/card16winner_cubit.dart';
import 'package:diamond/features/card16/card16game/cardgamecubits/cubit/card16_last10data_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/claimticket/claim_ticket_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/counter_sale_nettotpay_cubit/countersale_nettotpay_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/dkdWinner/dkd_winner_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_cubit1.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/password_change_cubit/password_change_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/selectdatestate/from_and_to_date_state_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/sounda_manager.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/constant/ticket_db.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/counternettopay/golden_counter_nettopay_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/get_and_view_result/golden_view_result_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/godlenlast10data/goldenlast10data_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/goldentimercubit/goldenchakritimercubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/lastticketdataclaim/last_ticket_data_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winamountcubit/get_win_amount_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/winnercubit/golden_chakri_winner_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/green_chakri_claim_ticket_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/claimticket/winamounthomepage/green_chakri_win_amount_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/drawtimecubit/green_draw_time_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/getandviewresultcubit/green_get_and_view_result_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenchakriWinner/green_winner_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greencounter_sale_nettotpay_cubit/green_countersale_nettotpay_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greengetandviewresultcubit1/green_get_and_view_result_cubit1.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/greenlast10data/green_last10_data_cubit.dart';
import 'package:diamond/features/greenchakrifuntimer/cubit/timercubit/green_timer_cubit.dart';
import 'package:diamond/features/utils/cubit/allaccountcubit/get_all_account_cubit.dart';
import 'package:diamond/features/utils/cubit/authcubit/auth_cubit.dart';
import 'package:diamond/features/utils/cubit/balance_update_cubit.dart/balance_update_cubit.dart';
import 'package:diamond/features/utils/cubit/globtimercubit/timer_cubit.dart';
import 'package:diamond/features/utils/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';



late IO.Socket socket;

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Ensure Flutter is initialized
  HttpOverrides.global = MyHttpOverrides(); // Disable SSL verification

  await windowManager.ensureInitialized();

  // Maximize the window by default
  windowManager.setFullScreen(true);

  String? _token;
  try {
    final prefs = await SharedPreferences.getInstance();

  _token = prefs.getString('token');
  } catch (e) {
    
  }

  // socket = createSocket(_token!);

  try {
     await StorageService.initialize();
   await SoundManager.preloadSounds();
  } catch (e) {
    print("eeeeeeeeeeee $e");
  }
  
  socket = IO.io(
    "https://31.97.231.48:3012", // live diamond
    // "http://localhost:1430/", // live diamond
    // "http://192.168.0.226:8000", // local diamond
    IO.OptionBuilder()
        .setTransports(['websocket'])
        .enableAutoConnect()
        .setExtraHeaders({'Cookie': 'token=$_token'}) // Send token as cookie
        .setAuth({'token': _token}) // Also send in auth for redundancy
        .build(),
  );
  // Connect the socket first before passing it to the cubits
  runApp(
      
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create:
                      (context) =>
                          GreenCountersaleNettotpayCubit(socket: socket)
                            ..initializeCounterSaleNettoPaySocket(
                              DateFormat('yyyy-MM-dd').format(DateTime.now()),
                              DateFormat('yyyy-MM-dd').format(DateTime.now()),
                              5,
                            ),
                ),
                  BlocProvider(
                  create:
                      (context) =>
                          GoldenCountersaleNettotpayCubit(socket: socket)
                            ..initializeCounterSaleNettoPaySocket(
                              DateFormat('yyyy-MM-dd').format(DateTime.now()),
                              DateFormat('yyyy-MM-dd').format(DateTime.now()),
                              4,
                            ),
                ),
                BlocProvider(
                  create:
                      (context) =>
                          GoldenChakriWinnerCubit(socket: socket)
                            ..initializeGoldenWinnerSocket(),
                ),

                BlocProvider(
                  create:
                      (context) =>
                          GreenWinnerCubit(socket: socket)
                            ..initializegreenWinnerSocket(),
                ),

                BlocProvider(
                  create: (context) => GetAllAccountCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => DasKaDamDrawTimeCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => GetLastTicketDataCubit(socket: socket),
                ),

                BlocProvider(
                  create: (context) => Card16Last10dataCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => GoldenLast10dataCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => Card12Last10dataCubit(socket: socket),
                ),

                BlocProvider(
                  create: (context) => GreenLast10DataCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => BalanceUpdateCubit(socket: socket),
                ),
                BlocProvider(
                  create:
                      (context) => GreenChakriWinAmountCubit(socket: socket),
                ),
                BlocProvider(
                  create:
                      (context) => GreenChakriClaimTicketCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                        winAmountCubit:
                            context.read<GreenChakriWinAmountCubit>(),
                      ),
                ),
                BlocProvider(
                  create: (context) => Card16DrawTimeCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => Card12DrawTimeCubit(socket: socket),
                ),
                BlocProvider(
                  create: (context) => GreenDrawTimeCubit(socket: socket),
                ),

                BlocProvider(
                  create:
                      (context) => GreenGetAndViewResultCubit(
                        socket: socket,
                        drawtimegreen: context.read<GreenDrawTimeCubit>(),
                      ),
                ),
                 BlocProvider(
                  create:
                      (context) => GoldenGetAndViewResultCubit(
                        socket: socket,
                       
                      ),
                ),

                BlocProvider(
                  create: (context) => FromAndToDateStateCubit(socket: socket),
                ),
                BlocProvider(
                  create:
                      (context) =>
                          DkdWinnerCubit(socket: socket)
                            ..initializeDKDWinnerSocket(),
                ),

                BlocProvider(
                  create:
                      (context) =>
                          Card16winnerCubit(socket: socket)
                            ..initializeCard16WinnerSocket(),
                ),
                BlocProvider(
                  create:
                      (context) =>
                          Card12winnerCubit(socket: socket)
                            ..initializeCard12WinnerSocket(),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => GetAndViewResultCubit1(socket: socket)
                        ..initializeDasKaDamResultsSocket1(
                          DateFormat('yyyy-MM-dd').format(DateTime.now()),
                          1,
                        ),
                ),
                //------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => GetAndViewResultCubit(socket: socket)
                        ..initializeGetResultsSocket(
                          DateFormat('yyyy-MM-dd').format(DateTime.now()),
                          1,
                        ),
                ),
                BlocProvider(
                  create:
                      (context) => Card16ViewResultCubit(socket: socket)
                        ..initializecard16GetResultsSocket(
                          DateFormat('yyyy-MM-dd').format(DateTime.now()),
                          1,
                        ),
                ),
                BlocProvider(
                  create:
                      (context) => Card12ViewResultCubit(socket: socket)
                        ..initializecard12GetResultsSocket(
                          DateFormat('yyyy-MM-dd').format(DateTime.now()),
                          1,
                        ),
                ),

                BlocProvider(
                  create:
                      (context) => GreenGetAndViewResultCubit1(socket: socket)
                        ..initializeGreenResultsSocket1(
                          DateFormat('yyyy-MM-dd').format(DateTime.now()),
                          1,
                        ),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => ClaimTicketCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                      ),
                ),

                BlocProvider(
                  create:
                      (context) => Card16ClaimTicketCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                      ),
                ),

                BlocProvider(
                  create:
                      (context) => Card12ClaimTicketCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                      ),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => CountersaleNettotpayCubit(socket: socket),
                ),

                BlocProvider(
                  create:
                      (context) =>
                          Card16CountersaleNettopayCubit(socket: socket),
                ),

                BlocProvider(
                  create:
                      (context) =>
                          Card12CountersaleNettopayCubit(socket: socket),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create: (context) => PasswordChangeCubit(socket: socket),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => GetWinAmountCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                      ),
                ),
                // ------------------------------------------------------------------------------------------------------
                BlocProvider(
                  create:
                      (context) => AuthCubit(
                        socket: socket,
                        balanceCubit: context.read<BalanceUpdateCubit>(),
                        last10datacubit: context.read<Card16Last10dataCubit>(),
                        card12last10datacubit:
                            context.read<Card12Last10dataCubit>(),
                        winamountcubit1: context.read<GetWinAmountCubit>(),
                        goldenlast10datacubit:
                            context.read<GoldenLast10dataCubit>(),
                        greenlast10datacubit:
                            context.read<GreenLast10DataCubit>(),
                      )..initializeSocket(),
                ),
                BlocProvider(
                  create:
                      (context) => DasKaDamTimerCubit(
                        socket: socket,
                        drawTime: context.read<DasKaDamDrawTimeCubit>(),
                      )..initializeDasKaDamTimerSocket(),
                ),
                BlocProvider(
                  create:
                      (context) => Card16timerCubit(
                        socket: socket,
                        drawTime: context.read<Card16DrawTimeCubit>(),
                      )..initializeCard16TimerSocket(),
                ),

                BlocProvider(
                  create:
                      (context) => Card12timerCubit(
                        socket: socket,
                        drawTime: context.read<Card12DrawTimeCubit>(),
                      )..initializeCard12TimerSocket(),
                ),

                BlocProvider(
                  create:
                      (context) => GoldenChakriTimerCubit(
                        socket: socket,
                        winnerCubit: context.read<GoldenChakriWinnerCubit>(),
                      )..initializegodenTimerSocket(),
                ),

                BlocProvider(
                  create:
                      (context) => GreenTimerCubit(
                        socket: socket,
                        drawTime: context.read<GreenDrawTimeCubit>(),
                      )..initializegreenTimerSocket(),
                ),
              ],
              child: MyApp(),
            ),
      
    );
  socket.onConnect((_) async {
    print("Socket Connected to server.");
        // WakelockPlus.enable();
  // databaseFactory = databaseFactoryFfi;
 
    
  });

  // Optional: Handle socket connection error if needed
  socket.onConnectError((error) {
    print("Socket connection error: $error");
  });

  // Optional: Handle socket disconnect
  socket.onDisconnect((_) {
    print("Socket disconnected.");
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // final dkdtimerCubit = context.read<DasKaDamDrawTimeCubit>();
    // final card16timerCubit = context.read<Card16DrawTimeCubit>();
    // final card12timerCubit = context.read<Card12DrawTimeCubit>();
    final card16winnerCubit = context.read<Card16winnerCubit>();

    return Sizer(
      builder: (context, orientation, deviceType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: SplashScreen(),
        );
      },
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
