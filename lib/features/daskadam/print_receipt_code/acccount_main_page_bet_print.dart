import 'dart:convert';
import 'dart:io';

// import 'package:saibaba/constants/get_formatted_date.dart';
import 'package:diamond/features/utils/constants/const.dart';
import 'package:flutter/material.dart';

import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:barcode/barcode.dart';
import 'package:sizer/sizer.dart';

class AcccountMainPageBetPrint {
  static Future<void> mainPageBetPrintReceipt(dynamic data) async {
    final pdf = pw.Document();

  
    ////////////////////////////////////////////////////////////////////
    // Extract values and store them as strings
    String success = data["success"].toString();
    String message = data["message"].toString();

    // Check if ticketId is a single string, single integer, or list
    var ticketIds = data["ticketId"];
    if (ticketIds is String || ticketIds is int) {
      // Single ticket ID, convert to list
      ticketIds = [ticketIds.toString()];
    } else if (ticketIds is List) {
      // It's already a list, make sure all items are strings
      ticketIds = ticketIds.map((ticket) => ticket.toString()).toList();
    }

    // Extract bet details for each ticketId
    for (var ticketId in ticketIds) {
      // Extract first bet details
      var bet = data["bets"].firstWhere(
        (bet) => bet["ticketId"].toString() == ticketId.toString(),
      );

      String drawTime = bet["drawTime"].toString();
      String drawDate = "${formatDate(bet["drawDate"])} $drawTime";
      String betTotal = bet["betTotal"].toString();
      String winAmount = bet["winAmount"].toString();
      String confirmTime = getCurrentDateTime();
      String userId = bet["userId"].toString();
      String username =
          bet["username"][0].toString() +
          bet["username"].toString().substring(1);

      int gameid = bet["gameId"];

      Map<String, String> bets = {};
      List<String> betKeys = [];
      List<String> betValues = [];
      int index = betKeys.length;

      if (gameid == 2 || gameid == 3  || gameid == 4 || gameid == 5) {
        for (int i = 0; i <= 9; i++) {
          String value = bet["bet$i"].toString();
          if (value != "0") {
            bets["bet$i"] = value;
            betKeys.add("$i");
            betValues.add(value);
          }
          // else {
          //   betKeys.add("");
          //   betValues.add('');
          // }
        }
      }

      if (gameid == 1) {
        for (int i = 1; i <= 12; i++) {
          String value = bet["bet$i"].toString();
          if (value != "0") {
            bets["bet$i"] = value;
            betKeys.add("$i");
            betValues.add(value);
          }
          // else {
          //   betKeys.add("");
          //   betValues.add('');
          // }
        }
      }

      ////////////////////////////////////////////////////////////////////

      // Generate Barcode SVG
      final Barcode code128 = Barcode.code39();
      final String svg = code128.toSvg(
        ticketId.toString(),
       width: 90,
        height: 35,
        drawText: false,
      );

      // Save Barcode SVG to local storage
      final directory = await getApplicationDocumentsDirectory();
      final filePath = "${directory.path}/barcode.svg";
      final file = File(filePath);
      await file.writeAsString(svg);

      List<pw.Widget> betRows = [];
       for (int i = 0; i < betKeys.length; i += 3) {
      betRows.add(
        pw.Container(
          width: 120, // Adjust width as needed
          height: 12, // Adjust height for better spacing
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.start,
            children: [
              for (int j = 0; j < 3; j++)
                if (i + j < betKeys.length)
                  pw.Row(
                    children: [
                      pw.SizedBox(
                        width: j == 0 ? 0 : 14,
                      ), // Space between numbers
                      pw.Text(
                        betKeys[i + j],
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 8), // Space between No and Qty
                      pw.Text(
                        betValues[i + j],
                        style: pw.TextStyle(
                                                   fontSize: 9,

                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  )
                else
                  pw.SizedBox(
                    width: 35,
                  ), // Ensures empty slots maintain alignment
            ],
          ),
        ),
      );
    }

      pdf.addPage(
        pw.Page(
          build: (pw.Context context) {
            return pw.Padding(
              padding: pw.EdgeInsets.only(left: -40, top: -30),
              child: pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    margin: pw.EdgeInsets.only(right: 2),
                    width: 64,
                    height: 30,
                    decoration: pw.BoxDecoration(
                      shape: pw.BoxShape.circle,
                      border: pw.Border.all(color: PdfColors.black, width: 3),
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        "Diamond",
                        textAlign: pw.TextAlign.center,
                        style: pw.TextStyle(
                          color: PdfColors.black,
                          fontWeight: pw.FontWeight.bold,
                          fontSize: 10.5,
                        ),
                      ),
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'FOR AMUSEMENT ONLY',
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.black,
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  // pw.Text( 'Fun Timer',
                  //     style: pw.TextStyle(
                  //       fontSize: 8,
                  //       fontWeight: pw.FontWeight.bold,
                  //     )),
                  pw.Text(
                gameid==1?    '10 Ka Dam':gameid == 4?"Fun Target":"Fun Timer",
                    style: pw.TextStyle(
                    fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                  pw.SizedBox(height: 2),
                  pw.Text(
                    'Draw : $drawDate',
                    style: pw.TextStyle(
                     fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 2),

                pw.Container(
                  width: 100,
                  height: 10,
                  child: pw.Row(
                    crossAxisAlignment: pw.CrossAxisAlignment.center,
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      // pw.SizedBox(width: 1),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                         fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 3),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                           fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 5),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                            fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 4.5),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 5),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 4),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                            fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                  pw.SizedBox(height: 4),
                  ...betRows,

               

              
                  pw.Text(
                    'Points : $betTotal',
                    style: pw.TextStyle(
                      fontSize: 10.sp,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

             

                  pw.Text(
                    "Ticket ID: ${ticketId.toString()}",
                    style: pw.TextStyle(
                    fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 1),

                  pw.Text(confirmTime,
                      style: pw.TextStyle(
                    fontSize: 9,
                        fontWeight: pw.FontWeight.bold,
                      )),
                  pw.SizedBox(height: 1),

                  pw.Text('GSTN : Under Process...',
                      style: pw.TextStyle(
                        fontSize: 9,
                        fontWeight: pw.FontWeight.bold,
                      )),
                  pw.SizedBox(height: 1),

                  pw.Text('Agent : $username',
                      style: pw.TextStyle(
                         fontSize: 9,
                        fontWeight: pw.FontWeight.bold,
                      )),
                  pw.SizedBox(height: 5),
                  pw.SvgImage(svg: svg),
                ],
              ),
            );
          },
        ),
      );
    }

    String url = await getDefaultPrinter();

    await Printing.directPrintPdf(
      printer: Printer(url: url),
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );

 
  }

  ///////////////////////// printing single ticket///////////////////////////////
  static Future<void> mainPageBetPrintSingleTicketReceipt(
    dynamic data,
    int gameid,
    String reprintMessage,
    String gamename
  ) async {
    final pdf = pw.Document();

    if (!data.containsKey("bets") ||
        !(data["bets"] is List) ||
        data["bets"].isEmpty) {
      print("Invalid data format: No bets found.");
      return;
    }

    // Extract ticket details from the first bet
    var bet = data["bets"][0];

    String ticketId = bet["ticketId"].toString();
    String drawTime = bet["drawTime"].toString();
    // String drawDate = "${bet["drawDate"].toString()} $drawTime";
    String drawDate = "${formatDate(bet["drawDate"])} $drawTime";
    String betTotal = bet["betTotal"].toString();
    String winAmount = bet["winAmount"].toString();
    String confirmTime = bet["confirmTime"].toString();
    String serverTime = getCurrentDateTime();
    String username = bet["username"];
    String gameName = bet["gameName"].toString();

    // Extract bet numbers and values
    Map<String, String> bets = {};
    List<String> betKeys = [];
    List<String> betValues = [];

    if (gameid == 1) {
      for (int i = 0; i <= 12; i++) {
      String value = bet["bet$i"].toString();
      if (value != "0") {
        bets["bet$i"] = value;
        betKeys.add("$i");
        betValues.add(value);
      }
    }
    }
    if (gameid == 4 || gameid == 5) {
      for (int i = 0; i <= 9; i++) {
      String value = bet["bet$i"].toString();
      if (value != "0") {
        bets["bet$i"] = value;
        betKeys.add("$i");
        betValues.add(value);
      }
    }
    }

    // Generate Barcode SVG
    final Barcode code128 = Barcode.code39();
    final String svg = code128.toSvg(
      ticketId,
      width: 90,
      height: 35,
      drawText: false,
    );

    // Save Barcode SVG to local storage
    final directory = await getApplicationDocumentsDirectory();
    final filePath = "${directory.path}/barcode.svg";
    final file = File(filePath);
    await file.writeAsString(svg);

    List<pw.Widget> betRows = [];
    for (int i = 0; i < betKeys.length; i += 3) {
      betRows.add(
        pw.Container(
          width: 120,
          height: 12,
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.start,
            children: [
              for (int j = 0; j < 3; j++)
                if (i + j < betKeys.length)
                  pw.Row(
                    children: [
                      pw.SizedBox(
                        width: j == 0 ? 0 : 14,
                      ), // Space between numbers
                      pw.Text(
                        betKeys[i + j],
                        style: pw.TextStyle(
                         fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 8), // Space between No and Qty
                      pw.Text(
                        betValues[i + j],
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  )
                else
                  pw.SizedBox(width: 35),
            ],
          ),
        ),
      );
    }

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: pw.EdgeInsets.only(left: -40, top: -30),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  width: 65,
                  height: 30,
                  decoration: pw.BoxDecoration(
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: PdfColors.black, width: 3),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      "Diamond",
                      textAlign: pw.TextAlign.center,
                      style: pw.TextStyle(
                        fontSize: 10.5,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'FOR AMUSEMENT ONLY',
                  style: pw.TextStyle(
                   fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
           "$gamename          $reprintMessage",
                  style: pw.TextStyle(
                     fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Draw : $drawDate',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Container(
                  width: 90,
                  height: 10,
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                        fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                         fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                         fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                           fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                         fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                          fontSize: 9,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 4),
                ...betRows,
                pw.SizedBox(height: 1),

                pw.Text(
                  'Points : $betTotal',
                  style: pw.TextStyle(
                    fontSize: 12.sp,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),

             
                pw.SizedBox(height: 1),

                pw.Text(
                  "Ticket ID: ${ticketId.toString()}",
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),

                pw.Text(confirmTime,
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    )),
                pw.SizedBox(height: 1),

                pw.Text('GSTN : Under Process...',
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    )),
                pw.SizedBox(height: 1),

                pw.Text('Agent : $username',
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    )),
                pw.SizedBox(height: 5),
                pw.SvgImage(svg: svg),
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
  }
}

Future<String> getDefaultPrinter() async {
  List<Printer> printers = await Printing.listPrinters();

  // Filter out virtual printers by name or model
  List<Printer> nonVirtualPrinters = printers.where((printer) {
    final name = printer.name.toLowerCase();
    final model = printer.model!.toLowerCase();
    
    // Define known virtual printer keywords
    return !name.contains('onenote') &&
           !name.contains('pdf') &&
           !model.contains('microsoft');
  }).toList();


  if (nonVirtualPrinters.isNotEmpty) {
    Printer defaultPrinter = nonVirtualPrinters.first;

    // print("All printers: $nonVirtualPrinters");
    // print('Connected Default Printer: ${defaultPrinter.url}');

    return defaultPrinter.name;
  } else {
    // print("No non-virtual printers found");
    return "No connected physical printer";
  }
}


// Future<String> getDefaultPrinter() async {
//   List<Printer> printers = await Printing.listPrinters();

//   // Filter out only connected printers
//   List<Printer> connectedPrinters =
//       printers.where((printer) => printer.url.isNotEmpty).toList();

//   if (connectedPrinters.isNotEmpty) {
//     // Select the first connected printer
//     Printer defaultPrinter = connectedPrinters.;

//     print("All printers $connectedPrinters");

//     print('Connected Default Printer: ${defaultPrinter.url}'); // Debugging

//     return defaultPrinter.name;
//   } else {
//     print("No connected printers found");
//     return "No connected printer";
//   }
// }

// Future<String> getDefaultPrinter() async {
//   List<Printer> printers = await Printing.listPrinters();

//   if (printers.isNotEmpty) {
//     // Assuming the first printer in the list is the default one
//     Printer defaultPrinter = printers.first;

//     // print("print all");
//     // print(printers);

//     print('Default Printer: ${defaultPrinter.url}'); // Debugging

//     // Now, you can use this printer for direct printing
//     // await printDirectly(defaultPrinter);

//     return defaultPrinter.name;
//   } else {
//     print("No printers found");
//     return "No name";
//   }
// }


