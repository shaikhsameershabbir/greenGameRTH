  import 'package:diamond/features/card12/card12game/car12print/card12_bet_print_receipt.dart';
import 'package:diamond/features/daskadam/print_receipt_code/counter_sale_print.dart';
import 'package:diamond/features/utils/cubit/allaccountcubit/get_all_account_cubit.dart';
import 'package:diamond/features/utils/cubit/allaccountcubit/get_all_account_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sizer/sizer.dart';

import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

  bool is_counter_sale = true;
  bool is_net_to_pay = false;
  // bool btnSelected = true;
  Color btnSelectedColor = Color(0xFF00b700);
  Color btnUnselectedColor = Color(0xFF00b700);

/////////////// Show Account For Account ////////////////
  void showAllAccountPopup(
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

    Future<void> _selectDateRange(StateSetter  setDialogState) async {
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
        setDialogState(() {
          _fromDate = picked.start;
          _toDate = picked.end;

          fromDate = "${_fromDate!.toLocal()}".split(' ')[0];
          toDate = "${_toDate!.toLocal()}".split(' ')[0];

          context
              .read<GetAllAccountCubit>()
              .getAllAccountData(fromDate, toDate);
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
                          onTap: () => _selectDateRange(setDialogState),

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
                                .read<GetAllAccountCubit>()
                                .getAllAccountData(
                                  fromDate,
                                  toDate,
                                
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
                                .read<GetAllAccountCubit>()
                                .getAllAccountData(
                                  currentDate,
                                  currentDate,
                                  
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
                                "All Account",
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
                      GetAllAccountCubit,
                      GetAllAccountState
                    >(
                      builder: (context, state) {
                        if (state is GetAllAccountStateUpdated) {
                          var data = state.data;
                          var totalUserBets = state.data[0]['totalUserBets'];

                          int listLength = totalUserBets.length;

                          try {
                            username = data[0]["username"];
                            playPoint = data[0]["playPoint"];
                            winAmount = data[0]["totalWinAmount"];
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
                              AllAccountTable(),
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
                                        "Game Id : All Account",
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
                                        "Play          ${data[0]["playPoint"].toString()}",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFFFFFFF),
                                        ),
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        "Win           ${data[0]["totalWinAmount"].toString()}",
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




class NetToPayPrint {
  static void netToPayPrintReceipt(
    username,
    fromDate,
    toDate,
    playPoint,
    winAmount,
    commission,
    nettopay,
    serverTime,
    gamename,
  ) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: pw.EdgeInsets.only(left: -50, top: -50),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  width: 60,
                  height: 30,
                  decoration: pw.BoxDecoration(
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: PdfColors.black, width: 4),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      "Diamond",
                      style: pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'FOR AMUSEMENT ONLY',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  gamename,
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'Net To Pay',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Retailer Code:  $username',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  '$fromDate  TO  $toDate',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Divider(),
                pw.SizedBox(height: 1),
                pw.Text(
                  'PLAY:       $playPoint',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'WIN:       $winAmount',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'Commission:       $commission',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'Retailer Bonus:       -0',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Divider(),
                pw.SizedBox(height: 3),
                pw.Text(
                  'Outstanding        $nettopay',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  '$serverTime',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 3),
              ],
            ),
          );
        },
      ),
    );
    String url = await getDefaultPrinter();

    await Printing.directPrintPdf(
      printer: Printer(url: url),
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );

    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }
}


class AllAccountTable extends StatelessWidget {
  const AllAccountTable({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return BlocBuilder<GetAllAccountCubit, GetAllAccountState>(
      builder: (context, state) {
        if (state is GetAllAccountStateUpdated) {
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
        style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }

  // Helper method for data cells
}