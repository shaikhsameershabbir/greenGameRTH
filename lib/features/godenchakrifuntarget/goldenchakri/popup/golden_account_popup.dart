
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/counternettopay/golden_counter_nettopay_cubit.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/cubit/counternettopay/golden_counter_nettopay_state.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/popup/golden_countersale_print_receipt.dart';
import 'package:diamond/features/godenchakrifuntarget/goldenchakri/popup/golden_nettopay_receipt.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

/////////////// Show Account For Account ////////////////
void goldenshowAccountPopup(
  BuildContext context,
  double screenWidth,
  double screenHeight,
) {
  bool is360x640 = screenWidth <= 640 && screenHeight >= 336;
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
    DateTime firstDate = DateTime(now.year - 5); // Allows selecting past dates
    DateTime lastDate = DateTime(now.year + 5); // Allows selecting future dates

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
            width: MediaQuery.of(context).size.width * 0.3, // Adjust the width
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
  Color btnSelectedColor = Colors.teal;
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
        style: TextStyle(fontSize: fontsize, color: Colors.black),
      ),
    );
  }

  is360x640
      ? showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                insetPadding: EdgeInsets.zero,
                child: SizedBox(
                  width: screenWidth * 0.9,
                  // height: screenHeight * 0.9,
                  child: Column(
                    children: [
                      // Header row with title and close button
                      Container(
                        width: screenWidth * 0.9,
                        height: screenHeight * 0.05,
                        color: Colors.teal,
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
                              child: Image.asset("assets/green_game/cross.png"),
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
                            bgColor:
                                is_counter_sale
                                    ? btnSelectedColor
                                    : btnUnselectedColor,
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
                            bgColor:
                                is_net_to_pay
                                    ? btnSelectedColor
                                    : btnUnselectedColor,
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
                            onTap: () async {
                              DateTime now = DateTime.now();
                              DateTime firstDate = DateTime(
                                now.year - 5,
                              ); // Allows selecting past dates
                              DateTime lastDate = DateTime(
                                now.year + 5,
                              ); // Allows selecting future dates

                              final DateTimeRange?
                              picked = await showDateRangePicker(
                                context: context,
                                firstDate: firstDate,
                                lastDate: lastDate,
                                initialDateRange:
                                    _fromDate != null && _toDate != null
                                        ? DateTimeRange(
                                          start: _fromDate!,
                                          end: _toDate!,
                                        )
                                        : null,
                                builder: (context, child) {
                                  return Center(
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.3, // Adjust the width
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.7, // Adjust the height
                                      child: Theme(
                                        data: ThemeData.light().copyWith(
                                          dialogTheme: DialogThemeData(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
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
                                setDialogState(() {
                                  _fromDate = picked.start;
                                  _toDate = picked.end;

                                  fromDate =
                                      "${_fromDate!.toLocal()}".split(' ')[0];
                                  toDate =
                                      "${_toDate!.toLocal()}".split(' ')[0];

                                  context
                                      .read<GoldenCountersaleNettotpayCubit>()
                                      .initializeCounterSaleNettoPaySocket(
                                        fromDate,
                                        toDate,
                                        4,
                                      );
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.only(
                                top: 5,
                                right: 65,
                                bottom: 5,
                                left: 5,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 0.2,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                "         Select Date",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              context
                                  .read<GoldenCountersaleNettotpayCubit>() //
                                  .initializeCounterSaleNettoPaySocket(
                                    fromDate,
                                    toDate,
                                    4,
                                  );
                            },
                            title: "SUBMIT",
                            fontsize: 12.sp,
                            bgColor: Color.fromARGB(255, 156, 151, 2),
                            borderRadius: 2,
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              String currentDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(DateTime.now());

                              context
                                  .read<GoldenCountersaleNettotpayCubit>()
                                  .initializeCounterSaleNettoPaySocket(
                                    currentDate,
                                    currentDate,
                                    4,
                                  );
                            },
                            title: "CANCEL",
                            fontsize: 12.sp,
                            bgColor: Colors.red,
                            borderRadius: 2,
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              if (is_net_to_pay) {
                                GoldenNettopayReceipt.netToPayPrintReceipt(
                                  username,
                                  fromDate,
                                  toDate,
                                  playPoint,
                                  winAmount,
                                  commission,
                                  nettopay,
                                  serverTime,
                                  "Fun Target",
                                );
                              } else {
                                GoldencounterSalePrintReceipt(
                                  username,
                                  fromDate,
                                  toDate,
                                  playPoint,
                                  winAmount,
                                  commission,
                                  nettopay,
                                  serverTime,
                                  "Fun Targer",
                                );
                              }
                            },
                            title: "Print",
                            fontsize: 12.sp,
                            bgColor: Color(0xFF21618c),
                            borderRadius: 2,
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.04),

                      BlocBuilder<
                        GoldenCountersaleNettotpayCubit,
                        GoldenCountersaleNettotpayState
                      >(
                        builder: (context, state) {
                          if (state is GoldenCountersaleNettotpayStateUpdated) {
                            var data = state.data;
                            var totalUserBets = state.data[0]['totalUserBets'];

                            int listLength = totalUserBets.length;

                            username = data[0]["username"];
                            playPoint =
                                data[0]["playPoint"] == 0
                                    ? "0"
                                    : data[0]["playPoint"].toString();
                            winAmount =
                                data[0]["totalWinAmount"] == 0
                                    ? "0"
                                    : data[0]["totalWinAmount"].toString();
                            commission =
                                data[0]["commission"] == 0
                                    ? "0"
                                    : data[0]["commission"].toString();
                            nettopay =
                                data[0]["netToPay"] == 0
                                    ? "0"
                                    : data[0]["netToPay"].toString();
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
                                    height: screenHeight * 0.5,
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 10),
                                        Text(
                                          "Game Id : Fun Targer",
                                          style: TextStyle(fontSize: 14.sp),
                                        ),
                                        SizedBox(height: 1),
                                        Text(
                                          "Counter Sale",
                                          style: TextStyle(fontSize: 14.sp),
                                        ),
                                        SizedBox(height: 1),
                                        Text(
                                          "Retailer Code : $username",
                                          style: TextStyle(fontSize: 14.sp),
                                        ),
                                        SizedBox(height: 1),
                                        Text(
                                          "$fromDate To $toDate",
                                          style: TextStyle(fontSize: 14.sp),
                                        ),
                                        SizedBox(height: 3),
                                        Divider(
                                          height: 2,
                                          color: Colors.black,
                                          thickness: 5,
                                        ),
                                        SizedBox(height: 3),
                                        Text(
                                          "Play          ${data[0]["playPoint"].toString()}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        SizedBox(height: 1),
                                        Text(
                                          "Win           ${data[0]["totalWinAmount"].toString()}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        is_net_to_pay
                                            ? SizedBox(height: 1)
                                            : Container(),
                                        is_net_to_pay
                                            ? Text(
                                              "Commission     ${data[0]["commission"].toString()}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.sp,
                                              ),
                                            )
                                            : Container(),
                                        SizedBox(height: 5),
                                        Divider(
                                          height: 2,
                                          color: Colors.black,
                                          thickness: 5,
                                        ),
                                        SizedBox(height: 5),
                                        is_net_to_pay
                                            ? Text(
                                              "Outstanding   ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString()) - double.parse(data[0]["commission"].toString())).toString()}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.sp,
                                              ),
                                            )
                                            : Text(
                                              "Outstanding   ${(int.parse(data[0]["playPoint"].toString()) - int.parse(data[0]["totalWinAmount"].toString())).toString()}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.sp,
                                              ),
                                            ),
                                        // SizedBox(height: 11),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 1),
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
      )
      : showDialog(
        context: context,
        builder: (BuildContext context) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              return Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                insetPadding: EdgeInsets.zero,
                child: SizedBox(
                  width: screenWidth * 0.9,
                  height: screenHeight * 0.9,
                  child: Column(
                    children: [
                      // Header row with title and close button
                      Container(
                        width: screenWidth * 0.9,
                        height: screenHeight * 0.05,
                        color: Colors.teal,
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
                              child: Image.asset("assets/green_game/cross.png"),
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
                            bgColor:
                                is_counter_sale
                                    ? btnSelectedColor
                                    : btnUnselectedColor,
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
                            bgColor:
                                is_net_to_pay
                                    ? btnSelectedColor
                                    : btnUnselectedColor,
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
                            onTap: () async {
                              DateTime now = DateTime.now();
                              DateTime firstDate = DateTime(
                                now.year - 5,
                              ); // Allows selecting past dates
                              DateTime lastDate = DateTime(
                                now.year + 5,
                              ); // Allows selecting future dates

                              final DateTimeRange?
                              picked = await showDateRangePicker(
                                context: context,
                                firstDate: firstDate,
                                lastDate: lastDate,
                                initialDateRange:
                                    _fromDate != null && _toDate != null
                                        ? DateTimeRange(
                                          start: _fromDate!,
                                          end: _toDate!,
                                        )
                                        : null,
                                builder: (context, child) {
                                  return Center(
                                    child: Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.3, // Adjust the width
                                      height:
                                          MediaQuery.of(context).size.height *
                                          0.7, // Adjust the height
                                      child: Theme(
                                        data: ThemeData.light().copyWith(
                                          dialogTheme: DialogThemeData(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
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
                                setDialogState(() {
                                  _fromDate = picked.start;
                                  _toDate = picked.end;

                                  fromDate =
                                      "${_fromDate!.toLocal()}".split(' ')[0];
                                  toDate =
                                      "${_toDate!.toLocal()}".split(' ')[0];

                                  context
                                      .read<GoldenCountersaleNettotpayCubit>()
                                      .initializeCounterSaleNettoPaySocket(
                                        fromDate,
                                        toDate,
                                        4,
                                      );
                                });
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.only(
                                top: 5,
                                right: 65,
                                bottom: 5,
                                left: 5,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.black,
                                  width: 0.2,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                "         Select Date",
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              context
                                  .read<GoldenCountersaleNettotpayCubit>()
                                  .initializeCounterSaleNettoPaySocket(
                                    fromDate,
                                    toDate,
                                    4,
                                  );
                            },
                            title: "SUBMIT",
                            fontsize: 12.sp,
                            bgColor: Color.fromARGB(255, 156, 151, 2),
                            borderRadius: 2,
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              String currentDate = DateFormat(
                                'yyyy-MM-dd',
                              ).format(DateTime.now());

                              context
                                  .read<GoldenCountersaleNettotpayCubit>()
                                  .initializeCounterSaleNettoPaySocket(
                                    currentDate,
                                    currentDate,
                                    4,
                                  );
                            },
                            title: "CANCEL",
                            fontsize: 12.sp,
                            bgColor: Colors.red,
                            borderRadius: 2,
                          ),
                          SizedBox(width: 5),
                          countersale_netto_pay(
                            onClick: () {
                              if (is_net_to_pay) {
                                GoldenNettopayReceipt.netToPayPrintReceipt(
                                  username,
                                  fromDate,
                                  toDate,
                                  playPoint,
                                  winAmount,
                                  commission,
                                  nettopay,
                                  serverTime,
                                  "Fun Target",
                                );
                              } else {
                                GoldencounterSalePrintReceipt(
                                  username,
                                  fromDate,
                                  toDate,
                                  playPoint,
                                  winAmount,
                                  commission,
                                  nettopay,
                                  serverTime,
                                  "Fun Target",
                                );
                              }
                            },
                            title: "Print",
                            fontsize: 12.sp,
                            bgColor: Color(0xFF21618c),
                            borderRadius: 2,
                          ),
                        ],
                      ),
                      SizedBox(height: screenHeight * 0.04),

                      BlocBuilder<
                        GoldenCountersaleNettotpayCubit,
                        GoldenCountersaleNettotpayState
                      >(
                        builder: (context, state) {
                          if (state is GoldenCountersaleNettotpayStateUpdated) {
                            var data = state.data;
                            var totalUserBets = state.data[0]['totalUserBets'];

                            int listLength = totalUserBets.length;

                            username = data[0]["username"];
                            playPoint =
                                data[0]["playPoint"] == 0
                                    ? "0"
                                    : data[0]["playPoint"].toString();
                            winAmount =
                                data[0]["totalWinAmount"] == 0
                                    ? "0"
                                    : data[0]["totalWinAmount"].toString();
                            commission =
                                data[0]["commission"] == 0
                                    ? "0"
                                    : data[0]["commission"].toString();
                            nettopay =
                                data[0]["netToPay"] == 0
                                    ? "0"
                                    : data[0]["netToPay"].toString();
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
                                      border: Border.all(color: Colors.black),
                                      borderRadius: BorderRadius.circular(1),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 10),
                                        Text("Game Id : Fun Target"),
                                        SizedBox(height: 10),
                                        Text("Counter Sale"),
                                        SizedBox(height: 10),
                                        Text("Retailer Code : $username"),
                                        SizedBox(height: 10),
                                        Text("$fromDate To $toDate"),
                                        SizedBox(height: 10),
                                        Divider(
                                          height: 2,
                                          color: Colors.black,
                                          thickness: 5,
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Play          ${data[0]["playPoint"].toString()}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          "Win           ${data[0]["totalWinAmount"].toString()}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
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
                                              ),
                                            )
                                            : Container(),
                                        SizedBox(height: 10),
                                        Divider(
                                          height: 2,
                                          color: Colors.black,
                                          thickness: 5,
                                        ),
                                        SizedBox(height: 10),
                                        is_net_to_pay
                                            ? Text(
                                              "Outstanding   ${(double.parse(data[0]["playPoint"].toString()) - double.parse(data[0]["totalWinAmount"].toString()) - double.parse(data[0]["commission"].toString())).toString()}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                              ),
                                            )
                                            : Text(
                                              "Outstanding   ${(int.parse(data[0]["playPoint"].toString()) - int.parse(data[0]["totalWinAmount"].toString())).toString()}",
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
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

////////////// above code ended here /////////////////////////

class AccountTable extends StatelessWidget {
  const AccountTable({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool is360x640 = screenWidth <= 640 && screenHeight >= 336;
    return BlocBuilder<
      GoldenCountersaleNettotpayCubit,
      GoldenCountersaleNettotpayState
    >(
      builder: (context, state) {
        if (state is GoldenCountersaleNettotpayStateUpdated) {
          // Accessing the list of bets from the response (assuming response is a List)
          var totalUserBets = state.data[0]['totalUserBets'];

          return is360x640
              ? Container(
                width: screenWidth * 0.6,
                height: screenHeight * 0.5,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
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
                    border: TableBorder.all(color: Colors.black, width: 1),
                    children: [
                      // Table header row
                      TableRow(
                        children: [
                          headerCell336640('Sr.No'),
                          headerCell336640('Date'),
                          headerCell336640('Play'),
                          headerCell336640('Win'),
                          headerCell336640('Point'),
                        ],
                      ),
                      // Dynamically generating rows
                      ...List.generate(totalUserBets.length, (index) {
                        var bet = totalUserBets[index];
                        return TableRow(
                          children: [
                            dataCell336640(
                              '${index + 1}',
                            ), // Index + 1 for Sr.No
                            dataCell336640(bet['date'], isDate: true),
                            dataCell336640('${bet['play']}'),
                            dataCell336640('${bet['win']}'),
                            dataCell336640('${bet['point']}'),
                          ],
                        );
                      }),
                    ],
                  ),
                ),
              )
              : Container(
                width: screenWidth * 0.6,
                height: screenHeight * 0.6,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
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
                    border: TableBorder.all(color: Colors.black, width: 1),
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

  Widget dataCell336640(String text, {bool bold = false, bool isDate = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: isDate ? Colors.blue : Colors.black, // Set blue for date cells
          decoration:
              isDate
                  ? TextDecoration.underline
                  : TextDecoration.none, // Underline for date cells
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget dataCell(String text, {bool bold = false, bool isDate = false}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: isDate ? Colors.blue : Colors.black, // Set blue for date cells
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

  Widget headerCell336640(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget headerCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper method for data cells
}
