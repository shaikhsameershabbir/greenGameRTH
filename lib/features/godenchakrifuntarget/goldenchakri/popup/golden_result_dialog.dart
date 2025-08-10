import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/get_and_view_result/golden_view_result_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/get_and_view_result/golden_view_result_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class GoldenResultDialog extends StatefulWidget {
  final int gameid;
  const GoldenResultDialog({super.key, required this.gameid});

  @override
  State<GoldenResultDialog> createState() => _ResultDialogState();
}

class _ResultDialogState extends State<GoldenResultDialog> {
  DateTime? selectedDate;
  late String newSelectedDate;

  @override
  void initState() {
    // TODO: implement initState
    getTodaysResultListByDate();
    super.initState();
  }

  void getTodaysResultListByDate() {
    newSelectedDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    // context
    //     .read<GetAndViewResultCubit>()
    //     .initializeGetResultsSocket(newSelectedDate);
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null && picked != selectedDate) {
      setState(() {
        print("picked date $picked");

        newSelectedDate = DateFormat('yyyy-MM-dd').format(picked);

        context.read<GoldenGetAndViewResultCubit>().initializeGetResultsSocket(
          newSelectedDate,
          widget.gameid,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Container(
        // color: Colors.pink,
        width: MediaQuery.of(context).size.width,
        // height: MediaQuery.of(context).size.height,

        // padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              // color: Colors.teal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'RESULT',
                    style: TextStyle(
                      color: Colors.brown,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Date and View Button
            GestureDetector(
              onTap: () => pickDate(context),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    const Text('Date: ', style: TextStyle(fontSize: 16)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.cyan[100],
                        border: Border.all(color: Colors.black),
                      ),
                      child: Text(
                        selectedDate != null ? newSelectedDate : 'Select Date',
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      // color: Colors.yellow,
                      child: const Text(
                        'View Result',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),

            // Date Header
            Container(
              color: Colors.grey[300],
              padding: const EdgeInsets.all(8),
              child: Center(
                child: Text(
                  newSelectedDate,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),

            // Results Grid
            // widget.gameid == 2
            //     ?
            ResultGrid(resultDate: newSelectedDate),
            // : ResultGrid10kaDam(
            //     resultDate: newSelectedDate,
            //   )
          ],
        ),
      ),
    );
  }
}

class ResultGrid extends StatefulWidget {
  final String resultDate;
  const ResultGrid({super.key, required this.resultDate});

  @override
  State<ResultGrid> createState() => _ResultGridState();
}

class _ResultGridState extends State<ResultGrid> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    bool is360x640 = width <= 640 && height >= 336;

    return BlocBuilder<GoldenGetAndViewResultCubit, GoldenGetAndViewResultState>(
      builder: (context, state) {
        if (state is GoldenResultLoaded) {
          final data = state.results;

          List<List<Map<String, dynamic>>> rowPairs = [];
          if (is360x640) {
            for (var i = 0; i < data.length; i += 5) {
              var chunk = data.sublist(
                i,
                i + 5 > data.length ? data.length : i + 5,
              );

              var drawTimeRow =
                  chunk.map((item) => item['drawTime'].toString()).toList();
              var winnerRow =
                  chunk.map((item) => item['winner'].toString()).toList();
              var xValueRow =
                  chunk.map((item) => item['xValue'].toString()).toList();

              rowPairs.add([
                {'type': 'drawTime', 'values': drawTimeRow},
                {'type': 'winner', 'values': winnerRow, 'xValues': xValueRow},
              ]);
            }
          } else {
            for (var i = 0; i < data.length; i += 9) {
              var chunk = data.sublist(
                i,
                i + 9 > data.length ? data.length : i + 9,
              );

              var drawTimeRow =
                  chunk.map((item) => item['drawTime'].toString()).toList();
              var winnerRow =
                  chunk.map((item) => item['winner'].toString()).toList();
              var xValueRow =
                  chunk.map((item) => item['xValue'].toString()).toList();

              rowPairs.add([
                {'type': 'drawTime', 'values': drawTimeRow},
                {'type': 'winner', 'values': winnerRow, 'xValues': xValueRow},
              ]);
            }
          }

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Column(
              children:
                  rowPairs.expand((pair) {
                    return pair.map((row) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(row['values'].length, (index) {
                          return Container(
                            width: 100,
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              // color: Colors.yellow
                            ),
                            alignment: Alignment.center,
                            child:
                                row['type'] == 'winner'
                                    ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "${row['values'][index]}",
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.red,
                                          ),
                                        ),
                                        SizedBox(width: 2),
                                        int.parse(row['xValues'][index]) > 1
                                            ? Image.asset(
                                              "assets/homepage/winner/${row['xValues'][index]}.png",
                                              width: 40,
                                              height: 40,
                                              fit: BoxFit.contain,
                                            )
                                            : Text(
                                              "N",
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.red,
                                              ),
                                            ),
                                      ],
                                    )
                                    : Text(
                                      row['values'][index],
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight:
                                            row['type'] == 'drawTime'
                                                ? FontWeight.normal
                                                : FontWeight.bold,
                                      ),
                                    ),
                          );
                        }),
                      );
                    });
                  }).toList(),
            ),
          );
        } else if (state is GoldenResultLoadedInitial) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text("No data available"));
        }
      },
    );
  }
}
