import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersale_nettopay_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12counternettopay/card12_countersalenettopay_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12viewresult/card12_view_result_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12viewresult/card12_view_result_state.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_cubit.dart';
import 'package:diamond/features/card12/card12game/cardgamecubits/card12winner/card12winner_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/counter_sale_nettotpay_cubit/countersale_nettotpay_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/dkdWinner/dkd_winner_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sizer/sizer.dart';

class Card12AccoutTable extends StatelessWidget {
  final List<Map<String, Color>> colors = [
    {'1': Color(0xFF74b273)},
    {'2': Color(0xFFd1248f)},
    {'3': Color(0xFFc0952c)},
    {'4': Color(0xFF956eff)},
    {'5': Color(0xFF80ba80)},
    {'6': Color(0xFFdb38a3)},
    {'7': Color(0xFFc9a449)},
    {'8': Color(0xFFa17eff)},
    {'9': Color(0xFF97c797)},
    {'10': Color(0xFFe557b9)},
    {'11': Color(0xFFd4b66e)},
    {'12': Color(0xFFb499fe)},
  ];

  Card12AccoutTable({super.key});

  @override
  Widget build(BuildContext context) {
    // Retrieve screen width using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return BlocBuilder<Card12ViewResultCubit, Card12ViewResultState>(
      builder: (context, resultCubitstate) {
        if (resultCubitstate is Card12ViewResultStateLoaded) {
          return SizedBox(
            width: screenWidth * 0.28,
            height: screenHeight * 0.875,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Table(
                border: TableBorder.all(color: Colors.white),
                columnWidths: {
                  0: FlexColumnWidth(2), // Adjust column widths as needed
                  1: FlexColumnWidth(2),
                },
                children: [
                  // Header row
                  TableRow(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 186, 77, 38),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Time',
                            style: TextStyle(
                              fontFamily: 'Times New Roman',
                              fontWeight: FontWeight.bold,
                              fontSize: 19.sp,
                              decoration: TextDecoration.none,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Center(
                          child: Text(
                            'Result',
                            style: TextStyle(
                              fontFamily: 'Times New Roman',
                              fontWeight: FontWeight.bold,
                              fontSize: 19.sp,
                              decoration: TextDecoration.none,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Data rows
                  for (int i = 0; i < resultCubitstate.results.length; i++)
                    TableRow(
                      decoration: BoxDecoration(
                        color: _getColorForWinner(
                          int.parse(resultCubitstate.results[i]['winner']),
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Text(
                              resultCubitstate.results[i]['drawTime'],
                              style: TextStyle(
                                fontFamily: 'Times New Roman',
                                fontWeight: FontWeight.bold,
                                fontSize: 12.sp,
                                decoration: TextDecoration.none,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: BlocBuilder<
                              Card12winnerCubit,
                              Card12winnerState
                            >(
                              builder: (context, state) {
                                if (state is Card12winnerStateUpdated) {
                                  return Text(
                                    resultCubitstate.results[i]['xValue'] > 1
                                        ? resultCubitstate.results[i]['winner']
                                                .toString() +
                                            " " +
                                            resultCubitstate
                                                .results[i]['xValue']
                                                .toString() +
                                            'X'.toString()
                                        : resultCubitstate.results[i]['winner'],
                                    style: TextStyle(
                                      fontFamily: 'Times New Roman',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                      decoration: TextDecoration.none,
                                      color: Colors.black,
                                    ),
                                  );
                                } else {
                                  return Text(
                                    resultCubitstate.results[i]['winner']
                                        .toString(),
                                    style: TextStyle(
                                      fontFamily: 'Times New Roman',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12.sp,
                                      decoration: TextDecoration.none,
                                      color: Colors.black,
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          );
        } else if (resultCubitstate is Card12winnerStateInitial) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text("No data available"));
        }
      },
    );
  }

  Color _getColorForWinner(int winner) {
    final colorMap = colors.firstWhere(
      (color) => color.containsKey(winner.toString()),
      orElse: () => {'1': Colors.white},
    );
    return colorMap[winner.toString()] ?? Colors.white;
  }
}

////////////// above code ended here /////////////////////////

class card12AccountTable extends StatelessWidget {
  const card12AccountTable({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return BlocBuilder<
      Card12CountersaleNettopayCubit,
      Card12CountersalenettopayState
    >(
      builder: (context, state) {
        if (state is CCard12CountersalenettopayStateUpdated) {
          // Accessing the list of bets from the response (assuming response is a List)
          var totalUserBets = state.data[0]['totalUserBets'];

          return Container(
            width: screenWidth * 0.6,
            height: screenHeight * 0.6,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white),
              borderRadius: BorderRadius.circular(1),
            ),
            padding: EdgeInsets.all(8),
            child: SingleChildScrollView(
              child: Table(
                columnWidths: {
                  0: FixedColumnWidth(50),
                  1: FixedColumnWidth(100),
                  2: FixedColumnWidth(60),
                  3: FixedColumnWidth(60),
                  4: FixedColumnWidth(60), // Point width
                },
                border: TableBorder.all(color: Colors.white, width: 1),
                children: [
                  // Table header row
                  TableRow(
                    children: [
                      headerCell('Sr.No'),
                      headerCell('Date'),
                      headerCell('Play'),
                      headerCell('Win'),
                      headerCell('Point'),
                    ],
                  ),
                  // Dynamically generating rows
                  ...List.generate(totalUserBets.length, (index) {
                    var bet = totalUserBets[index];
                    return TableRow(
                      children: [
                        dataCell('${index + 1}'), // Index + 1 for Sr.No
                        dataCell(bet['date'], isDate: true),
                        dataCell('${bet['play']}'),
                        dataCell('${bet['win']}'),
                        dataCell('${bet['point']}'),
                      ],
                    );
                  }),
                ],
              ),
            ),
          );
        } else {
          // Handle other states if needed
          return Container(); // Placeholder or loading widget
        }
      },
    );
  }

  Widget dataCell(String text, {bool bold = false, bool isDate = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: isDate ? Colors.blue : Colors.white, // Set blue for date cells
          decoration:
              isDate
                  ? TextDecoration.underline
                  : TextDecoration.none, // Underline for date cells
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper method for header cells
  Widget headerCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFFFFFFF)),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper method for data cells
}
