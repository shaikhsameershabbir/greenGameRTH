import 'package:diamond/features/daskadam/daskadamcubit/cubit/drawtimecubit/draw_time_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_cubit.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit/get_and_view_result_state.dart';
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_cubit1.dart'
    as cubit1;
import 'package:diamond/features/daskadam/daskadamcubit/cubit/getandviewresultcubit1/get_and_view_result_state1.dart'
    as cubitstate;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

void showResultDialog10KaDam(BuildContext context, gameid) {
  showDialog(
    barrierDismissible: false,
    context: context,
    builder: (context) => ResultDialog10KaDam(gameid: gameid),
  );
}

class ResultDialog10KaDam extends StatefulWidget {
  final int gameid;
  const ResultDialog10KaDam({super.key, required this.gameid});

  @override
  State<ResultDialog10KaDam> createState() => _ResultDialog10KaDamState();
}

class _ResultDialog10KaDamState extends State<ResultDialog10KaDam> {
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
        // print("picked date $picked");

        newSelectedDate = DateFormat('yyyy-MM-dd').format(picked);
        // print("new selected date $newSelectedDate");

        // print("------------------------ hitted 1 -------------------------");
        context
            .read<cubit1.GetAndViewResultCubit1>()
            .initializeDasKaDamResultsSocket1(newSelectedDate, widget.gameid);
        // print("------------------------ hitted 2 -------------------------");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      // backgroundColor: Colors.yellow,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          // color: Colors.black,
          width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height * 0.9,
          // padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                color: Colors.teal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'RESULT',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Text(
                        'X',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        context
                            .read<DasKaDamDrawTimeCubit>()
                            .initializeDrawTimeSocket();
                        String newSelectedDate = DateFormat(
                          'yyyy-MM-dd',
                        ).format(DateTime.now());

                        context
                            .read<GetAndViewResultCubit>()
                            .initializeGetResultsSocket(newSelectedDate, 1);
                        Navigator.pop(context);
                      },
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
                          selectedDate != null
                              ? newSelectedDate
                              : 'Select Date',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        color: Colors.yellow,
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

              ResultGrid10kaDam(resultDate: newSelectedDate),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultGrid10kaDam extends StatefulWidget {
  final String resultDate;
  const ResultGrid10kaDam({super.key, required this.resultDate});

  @override
  State<ResultGrid10kaDam> createState() => _ResultGrid10kaDamState();
}

class _ResultGrid10kaDamState extends State<ResultGrid10kaDam> {
  @override
  Widget build(BuildContext context) {
    double screenwidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    
    bool isSmallScreen = screenwidth < 1024 && screenheight < 768;
    bool is360x640 = screenwidth <= 640 && screenheight >= 336;
    bool is1024x768 = screenwidth <= 1024 && screenheight >= 768;
    return BlocBuilder<
      cubit1.GetAndViewResultCubit1,
      cubitstate.GetAndViewResultState1
    >(
      builder: (context, state) {
        if (state is cubitstate.DasKaDamResultLoaded1) {
          final data = state.results;

          List<List<Map<String, dynamic>>> rowPairs = [];
          if (is360x640) {
            for (var i = 0; i < data.length; i += 4) {
              var chunk = data.sublist(
                i,
                i + 4 > data.length ? data.length : i + 4,
              );

              // Create two rows for each chunk
              var drawTimeRow =
                  chunk.map((item) => item['drawTime'].toString()).toList();
              var winnerRow =
                  chunk.map((item) => item['winner'].toString()).toList();
              var xValueRow =
                  chunk.map((item) => item['xValue']).toList(); // Keep as int

              rowPairs.add([
                {'type': 'drawTime', 'values': drawTimeRow},
                {'type': 'winner', 'values': winnerRow, 'xValues': xValueRow},
              ]);
            }
          } else {
            for (var i = 0; i < data.length; i += 12) {
              var chunk = data.sublist(
                i,
                i + 12 > data.length ? data.length : i + 12,
              );

              // Create two rows for each chunk
              var drawTimeRow =
                  chunk.map((item) => item['drawTime'].toString()).toList();
              var winnerRow =
                  chunk.map((item) => item['winner'].toString()).toList();
              var xValueRow =
                  chunk.map((item) => item['xValue']).toList(); // Keep as int

              rowPairs.add([
                {'type': 'drawTime', 'values': drawTimeRow},
                {'type': 'winner', 'values': winnerRow, 'xValues': xValueRow},
              ]);
            }
          }

          return SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                children:
                    rowPairs.expand((pair) {
                      return pair.map((row) {
                        return Row(
                          children: List.generate(row['values'].length, (
                            index,
                          ) {
                            String value = row['values'][index];
                            int xValue =
                                (row['xValues'] != null &&
                                        row['xValues'].length > index)
                                    ? row['xValues'][index] as int
                                    : 1; // Default to 1 if null

                            return Container(
                              width:is1024x768? 85:100,
                              height:is1024x768? 40:50,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                color:
                                    row['type'] == 'drawTime'
                                        ? Colors.grey.shade100
                                        : Colors.white,
                              ),
                              alignment: Alignment.center,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    value,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight:
                                          row['type'] == 'drawTime'
                                              ? FontWeight.normal
                                              : FontWeight.bold,
                                    ),
                                  ),
                                  if (row['type'] == 'winner' &&
                                      xValue > 1) ...[
                                    SizedBox(
                                      width: 4,
                                    ), // Space between text and xValue
                                    Text(
                                      "${xValue}X",
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.red, // Optional styling
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            );
                          }),
                        );
                      });
                    }).toList(),
              ),
            ),
          );
        } else if (state is ResultLoadedInitial) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text("No data available"));
        }
      },
    );
  }
}

////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////
void showResultDialog(BuildContext context, gameid) {
  showDialog(
    context: context,
    builder: (context) => ResultDialog(gameid: gameid),
  );
}

class ResultDialog extends StatefulWidget {
  final int gameid;
  const ResultDialog({super.key, required this.gameid});

  @override
  State<ResultDialog> createState() => _ResultDialogState();
}

class _ResultDialogState extends State<ResultDialog> {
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
        // print("picked date $picked");

        newSelectedDate = DateFormat('yy-MM-dd').format(picked);
        // print("new selected date $newSelectedDate");

        // print("------------------------ hitted 1 -------------------------");
        context.read<GetAndViewResultCubit>().initializeGetResultsSocket(
          newSelectedDate,
          widget.gameid,
        );
        // print("------------------------ hitted 2 -------------------------");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          width: MediaQuery.of(context).size.width,
          // height: MediaQuery.of(context).size.height * 0.9,
          // padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/bg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                color: Colors.white,
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(""),
                    Spacer(),
                    const Text(
                      'RESULT',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: const Text(
                        'X',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Date: ', style: TextStyle(fontSize: 16)),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF00b700),
                          border: Border.all(color: Colors.black),
                        ),
                        child: Text(
                          selectedDate != null
                              ? newSelectedDate
                              : 'Select Date',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        color: Color(0xFF00b700),
                        child: const Text(
                          'View Result',
                          style: TextStyle(
                            color: Colors.white,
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
              widget.gameid == 2
                  ? ResultGrid(resultDate: newSelectedDate)
                  : ResultGrid10kaDam(resultDate: newSelectedDate),
            ],
          ),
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
    return BlocBuilder<GetAndViewResultCubit, GetAndViewResultState>(
      builder: (context, state) {
        if (state is ResultLoaded) {
          final data = state.results;

          List<List<Map<String, dynamic>>> rowPairs = [];
          for (var i = 0; i < data.length; i += 16) {
            var chunk = data.sublist(
              i,
              i + 16 > data.length ? data.length : i + 16,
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

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SingleChildScrollView(
              child: Column(
                children:
                    rowPairs.expand((pair) {
                      return pair.map((row) {
                        return Row(
                          children: List.generate(row['values'].length, (
                            index,
                          ) {
                            return Container(
                              width: 100,
                              height: 50,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                color: Colors.yellow,
                              ),
                              alignment: Alignment.center,
                              child:
                                  row['type'] == 'winner'
                                      ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/cardgame/mainpageimages/wincards/${row['values'][index]}.png",
                                            width: 40,
                                            height: 40,
                                            fit: BoxFit.contain,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            int.parse(row["xValues"][index]) < 2
                                                ? "N"
                                                : "${row['xValues'][index]}X",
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
            ),
          );
        } else if (state is ResultLoadedInitial) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return const Center(child: Text("No data available"));
        }
      },
    );
  }
}
