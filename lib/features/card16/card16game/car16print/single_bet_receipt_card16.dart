import 'dart:io';

// import 'package:saibaba/constants/get_formatted_date.dart';

import 'package:diamond/features/card16/card16game/widgets/car16nettopa_print_receipt.dart';
import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:barcode/barcode.dart';

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rive/rive.dart';

import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:barcode/barcode.dart';
import 'package:intl/intl.dart';

// import 'package:saibaba/print_receipt_code/acccount_main_page_bet_print.dart';
String formatDate(String isoDate) {
  DateTime dateTime = DateTime.parse(isoDate).toLocal();
  return DateFormat("dd-MM-yyyy").format(dateTime);
}

String getCurrentDateTime() {
  String formattedDateTime = DateFormat(
    "dd-MM-yyyy hh:mm:ss a",
  ).format(DateTime.now());

  return formattedDateTime;
}

class SingleBetReceiptCard16 {
  static Future<void> card16BetPrintReceipt(
    dynamic data,
    String reprintMessage,
  ) async {
    final pdf = pw.Document();
    Map<String, dynamic> response = data;

    // Extracting bets from data
    List<Map<String, dynamic>> bets = List<Map<String, dynamic>>.from(
      data["bets"],
    );
    if (bets.isEmpty) return;

    Map<String, String> betReplacements = {
      "bet1": "AH",
      "bet2": "AS",
      "bet3": "AD",
      "bet4": "AC",
      "bet5": "KH",
      "bet6": "KS",
      "bet7": "KD",
      "bet8": "KC",
      "bet9": "QH",
      "bet10": "QS",
      "bet11": "QD",
      "bet12": "QC",
      "bet13": "JH",
      "bet14": "JS",
      "bet15": "JD",
      "bet16": "JC",
    };

    // List<Map<String, dynamic>> bets =
    //     List<Map<String, dynamic>>.from(data["bets"]);
    // if (bets.isEmpty) return;

    Map<String, int> filteredBets = {}; // Stores non-zero bets
    List<String> betKeys = [];
    List<String> betValues = [];

    Map<String, dynamic> bet = bets.first; // Getting the first bet object

    for (int i = 1; i <= 16; i++) {
      String key = "bet$i";
      int value = bet[key];

      if (value > 0) {
        String newKey = betReplacements[key] ?? key; // Replace key if in map
        filteredBets[newKey] = value;
        betKeys.add(newKey);
        betValues.add(value.toString());
      }
    }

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
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.SizedBox(width: 8), // Space between No and Qty
                      pw.Text(
                        betValues[i + j],
                        style: pw.TextStyle(
                          fontSize: 7,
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

    // Extract values
    // bool success = response["success"];
    // String message = response["message"];
    String ticketId = bet["ticketId"].toString();

    // String betId = bet["betId"].toString();
    String gameId = bet["gameId"].toString();
    String username = bet["username"];
    String userId = bet["userId"].toString();
    String drawTime = bet["drawTime"];
    String drawDate = bet["drawDate"];
    String betTicketId = bet["ticketId"].toString();
    String? winner = bet["winner"].toString();
    String startBalance = bet["startBalance"].toString();
    String endBalance = bet["endBalance"].toString();
    String gameName = bet["gameName"];
    String winAmount = bet["winAmount"].toString();
    String betTotal = bet["betTotal"].toString();

    String serverTime = getCurrentDateTime();

    // Parse the ISO 8601 date-time string
    DateTime dateTime = DateTime.parse(drawDate);

    // Convert to Local Time
    DateTime localTime = dateTime.toLocal();

    // Format the date and time as "yyyy-MM-dd HH:mm"
    String formattedDrawTime = DateFormat("dd-MM-yyyy").format(localTime);

    // Generate Barcode SVG
    final Barcode code128 = Barcode.code39();
    final String svg = code128.toSvg(
      ticketId,
      width: 90,
      height: 35,
      drawText: false,
    );

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: pw.EdgeInsets.only(left: -40),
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
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
                ),
                pw.SizedBox(height: 3),
                pw.Text(
                  '16 Card     $reprintMessage',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'Draw:$formattedDrawTime $drawTime',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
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

                pw.SizedBox(height: 5),
                ...betRows,

                pw.SizedBox(height: 5),
                pw.Text(
                  'Points:    $betTotal',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                // pw.SizedBox(height: ),
                pw.Text(
                  'Ticket ID:    $ticketId',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                // pw.SizedBox(height: 5),
                pw.Text(
                  '$serverTime',
                  style: pw.TextStyle(
                   fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  'GSTN : Under Process...',
                  style: pw.TextStyle(
                     fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                // pw.SizedBox(height: 5),
                pw.Text(
                  'Agent : $username',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Container(
                  margin: pw.EdgeInsets.only(left: 1),
                  child: pw.SvgImage(svg: svg),
                ),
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

    print("All printers: $nonVirtualPrinters");
    print('Connected Default Printer: ${defaultPrinter.url}');

    return defaultPrinter.name;
  } else {
    print("No non-virtual printers found");
    return "No connected physical printer";
  }
}