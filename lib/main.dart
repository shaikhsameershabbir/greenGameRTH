import 'dart:async';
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
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_cubit1.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/password_change_cubit/password_change_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/selectdatestate/from_and_to_date_state_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/timercubit/dkd_timer_cubit.dart';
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
import 'package:diamond/features/utils/screens/login.dart';
import 'package:diamond/features/utils/screens/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:window_manager/window_manager.dart';

import 'features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_cubit.dart';
import 'features/godenchakrifuntarget/goldenchakri/constant/sounda_manager.dart';
import 'package:path/path.dart' as p;
import 'package:flutter/foundation.dart';

late IO.Socket socket;

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      // Write initial log to ensure file exists
      logError(source: "main()", error: "App started");

      FlutterError.onError = (details) {
        FlutterError.presentError(details);

        final sourceLocation = _extractSourceLocation(details.stack);

        logError(
          source: 'FlutterError.onError → $sourceLocation',
          error: details.exception,
          stack: details.stack,
          detail: details,
        );
      };

      HttpOverrides.global = MyHttpOverrides();
      await windowManager.ensureInitialized();
      await windowManager.setFullScreen(true);
      try {
        await StorageService.initialize();
        await SoundManager.preloadSounds();
      } catch (e, s) {
        logError(
          source: "main()-StorageService-SoundManager",
          error: e,
          stack: s,
        );
      }

      Intl.defaultLocale = 'en_US';

      runApp(const MyApp());
    },
    (error, stack) {
      
      logError(source: 'runZonedGuarded', error: error, stack: stack);
    },
  );
}

void logError({
  required String source,
  required Object error,
  StackTrace? stack,
  FlutterErrorDetails? detail,
}) {
  final now = DateTime.now().toIso8601String();

  // Extract first relevant stack trace line with your package path
  String stackInfo = 'No matching stack trace found';
  if (stack != null) {
    try {
      final lines = stack.toString().split('\n');
      final targetLine = lines.firstWhere(
        (line) => line.contains('package:diamond/features/'),
        orElse: () => '',
      );
      if (targetLine.isNotEmpty) {
        // Example stack line format:
        // #1      SomeClass.someMethod (package:diamond/features/path/file.dart:42:15)
        final regex = RegExp(r'\(?package:diamond\/features\/(.+\.dart):(\d+):(\d+)\)?');
        final match = regex.firstMatch(targetLine);
        if (match != null) {
          final relativePath = match.group(1);
          final lineNumber = match.group(2);
          final columnNumber = match.group(3);
          stackInfo = '${relativePath ?? 'unknown.dart'}:$lineNumber:$columnNumber';
        } else {
          stackInfo = targetLine.trim();
        }
      }
    } catch (e) {
      stackInfo = 'Error parsing stack trace: $e';
    }
  }

  final buffer = StringBuffer();
  buffer.writeln('----- ERROR [$now] -----');
  buffer.writeln('Source     : $source');
  buffer.writeln('Error      : $error');
  buffer.writeln('StackTrace : $stackInfo');
  buffer.writeln('---------------------------\n');

  final logData = buffer.toString();

  print(logData);

  try {
    final appDataDir = Platform.environment['APPDATA']!;
    final appDataPath = Directory(p.join(appDataDir, 'kuber'));
    if (!appDataPath.existsSync()) {
      appDataPath.createSync(recursive: true);
    }
    final appDataLog = File(p.join(appDataPath.path, 'error_log.txt'));
    appDataLog.writeAsStringSync(logData, mode: FileMode.append);
  } catch (e) {
    debugPrint('Failed to write to APPDATA: $e');
  }

  try {
    final exeDir = Platform.resolvedExecutable;
    final installDir = File(exeDir).parent.parent.path;
    final releaseLog = File(p.join(installDir, 'error_log.txt'));
    releaseLog.writeAsStringSync(logData, mode: FileMode.append);
  } catch (e) {
    debugPrint('Failed to write to Program Files path: $e');
  }
}


// void logError({
//   required String source,
//   required Object error,
//   StackTrace? stack,
//   FlutterErrorDetails? detail,
// }) {
//   final now = DateTime.now().toIso8601String();

//   // Extract first relevant stack trace line pointing to project files
//   String stackInfo = 'No project stack found';
//   if (stack != null) {
//     try {
//       final lines = stack.toString().split('\n');
//       final dartLine = lines.firstWhere(
//         (line) => line.contains('package:diamond/features/'),
//         orElse: () => '',
//       );
//       if (dartLine.isNotEmpty) {
//         // Example stack line:
//         // #1      SomeClass.someMethod (package:diamond/features/xyz/abc.dart:42:15)
//         final regex = RegExp(r'\(?(package:diamond/features/.+\.dart):(\d+):(\d+)\)?');
//         final match = regex.firstMatch(dartLine);
//         if (match != null) {
//           final filePath = match.group(1);
//           final lineNumber = match.group(2);
//           final columnNumber = match.group(3);
//           final fileName = filePath != null ? p.basename(filePath) : 'unknown.dart';
//           stackInfo = '$fileName:$lineNumber:$columnNumber';
//         } else {
//           stackInfo = dartLine.trim();
//         }
//       }
//     } catch (e) {
//       stackInfo = 'Error parsing stack trace: $e';
//     }
//   }

//   final buffer = StringBuffer();
//   buffer.writeln('----- ERROR [$now] -----');
//   buffer.writeln('Source     : $source');
//   buffer.writeln('Error      : $error');
//   buffer.writeln('StackTrace : $stackInfo');
//   buffer.writeln('---------------------------\n');

//   final logData = buffer.toString();

//   print(logData); // Print to console or write to file

//   // Writing logs to disk (AppData)
//   try {
//     final appDataDir = Platform.environment['APPDATA']!;
//     final appDataPath = Directory(p.join(appDataDir, 'kuber'));
//     if (!appDataPath.existsSync()) {
//       appDataPath.createSync(recursive: true);
//     }
//     final appDataLog = File(p.join(appDataPath.path, 'error_log.txt'));
//     appDataLog.writeAsStringSync(logData, mode: FileMode.append);
//   } catch (e) {
//     debugPrint('Failed to write to APPDATA: $e');
//   }

//   // Writing logs to release directory (e.g., Program Files)
//   try {
//     final exeDir = Platform.resolvedExecutable;
//     final installDir = File(exeDir).parent.parent.path;
//     final releaseLog = File(p.join(installDir, 'error_log.txt'));
//     releaseLog.writeAsStringSync(logData, mode: FileMode.append);
//   } catch (e) {
//     debugPrint('Failed to write to Program Files path: $e');
//   }
// }

String safeFormattedDate() {
  try {
    return DateFormat('yyyy-MM-dd').format(DateTime.now());
  } catch (e, s) {
    logError(source: "main()-safeFormattedDate", error: e, stack: s);
    return DateTime.now().toIso8601String(); // Fallback
  }
}

String _extractSourceLocation(StackTrace? stack) {
  if (stack == null) return 'Unknown location';

  final lines = stack.toString().trim().split('\n');

  for (final line in lines) {
    // Skip Flutter internal lines
    if (line.contains('package:flutter/') || line.contains('dart-sdk')) continue;

    final match = RegExp(r'#\d+\s+.*\((.*?):(\d+):(\d+)\)').firstMatch(line);
    if (match != null) {
      final file = match.group(1);
      final lineNum = match.group(2);
      final columnNum = match.group(3);
      return '$file:$lineNum:$columnNum';
    }
  }

  return 'Unknown location';
}




class ErrorScreen extends StatelessWidget {
  final String error;
  const ErrorScreen({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("${error}")));
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
    bool initialized = false;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _initializeAppSocketAndPrefs();
  }
 @override
  void dispose() {
    _isDisposed = true;
    socket?.dispose(); // Optional: Clean up socket
    super.dispose();
  }

 Future<void> _initializeAppSocketAndPrefs() async {
    try {
      final token = '';

      socket = IO.io(
        "https://31.97.231.48:3012",
        // "http://localhost:1430/",
        IO.OptionBuilder()
            .setTransports(['websocket'])
            .enableAutoConnect()
            .setExtraHeaders({'Cookie': 'token=$token'})
            .setAuth({'token': token})
            .build(),
      );

      await Future.delayed(const Duration(milliseconds: 100));

      socket!.onConnect((_) {
        if (_isDisposed) return;
        print("Socket connected...");
        setState(() => initialized = true);
      });

      socket!.onConnectError((data) {
        print("Socket connection error: $data");
        _fallbackToLogin();
      });

      socket!.onError((data) {
        print("Socket error: $data");
        _fallbackToLogin();
      });

      socket!.connect();

      Future.delayed(const Duration(seconds: 5), () {
        if (!initialized && !_isDisposed) _fallbackToLogin();
      });
    } catch (e, s) {
      logError(source: "Exception during initialization", error: e, stack: s);
      _fallbackToLogin();
    }
  }

  void _fallbackToLogin() {
    if (_isDisposed) return;
    setState(() {
      initialized = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (_, __, ___) {
        if (!initialized) {
          return const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: SplashScreen(),
          );
        }

        final IO.Socket fallbackSocket = socket;
        socket = fallbackSocket;
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create:
                  (context) => GreenCountersaleNettotpayCubit(socket: socket)
                    ..initializeCounterSaleNettoPaySocket(
                      safeFormattedDate(),
                      safeFormattedDate(),
                      5,
                    ),
            ),
            BlocProvider(
              create:
                  (context) => GoldenCountersaleNettotpayCubit(socket: socket)
                    ..initializeCounterSaleNettoPaySocket(
                      safeFormattedDate(),
                      safeFormattedDate(),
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
              create: (context) => GreenChakriWinAmountCubit(socket: socket),
            ),
            BlocProvider(
              create:
                  (context) => GreenChakriClaimTicketCubit(
                    socket: socket,
                    balanceCubit: context.read<BalanceUpdateCubit>(),
                    winAmountCubit: context.read<GreenChakriWinAmountCubit>(),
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
              create: (context) => GoldenGetAndViewResultCubit(socket: socket),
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
                    ..initializeDasKaDamResultsSocket1(safeFormattedDate(), 1),
            ),
            //------------------------------------------------------------------------------------------------------
            BlocProvider(
              create:
                  (context) =>
                      GetAndViewResultCubit(socket: socket)
                        ..initializeGetResultsSocket(safeFormattedDate(), 1),
            ),
            BlocProvider(
              create:
                  (context) => Card16ViewResultCubit(socket: socket)
                    ..initializecard16GetResultsSocket(safeFormattedDate(), 1),
            ),
            BlocProvider(
              create:
                  (context) => Card12ViewResultCubit(socket: socket)
                    ..initializecard12GetResultsSocket(safeFormattedDate(), 1),
            ),

            BlocProvider(
              create:
                  (context) =>
                      GreenGetAndViewResultCubit1(socket: socket)
                        ..initializeGreenResultsSocket1(safeFormattedDate(), 1),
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
              create: (context) => CountersaleNettotpayCubit(socket: socket),
            ),

            BlocProvider(
              create:
                  (context) => Card16CountersaleNettopayCubit(socket: socket),
            ),

            BlocProvider(
              create:
                  (context) => Card12CountersaleNettopayCubit(socket: socket),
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
                    greenlast10datacubit: context.read<GreenLast10DataCubit>(),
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
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Login(),
          ),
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
