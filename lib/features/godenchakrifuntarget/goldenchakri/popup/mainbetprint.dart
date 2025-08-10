import 'dart:io';

import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:barcode/barcode.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';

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

      if (gameid == 2 || gameid == 3) {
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
                           fontSize: 9,
                        ),
                      ),
                    ),
                  ),
                  pw.SizedBox(height: 2),
                  pw.Text(
                    'FOR AMUSEMENT ONLY',
                    style: pw.TextStyle(
                      fontSize: 8,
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
                    gameid == 1
                        ? '10kadam'
                        : gameid == 2
                        ? 'Fun Timer'
                        : gameid == 3
                        ? 'Fun Target'
                        : '',
                    style: pw.TextStyle(
                      fontSize: 8,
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

                  // pw.Divider(),
                  pw.Text(
                    'Points : $betTotal',
                    style: pw.TextStyle(
                       fontSize: 9,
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

                  pw.Text(
                    confirmTime,
                    style: pw.TextStyle(
                      fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 1),

                  pw.Text(
                    'GSTN : Under Process...',
                    style: pw.TextStyle(
                       fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.SizedBox(height: 1),

                  pw.Text(
                    'Agent : $username',
                    style: pw.TextStyle(
                        fontSize: 9,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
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

    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }

  ///////////////////////// //////////////////////////////////////////
  /////////////////////////////////////////////////////////////////////////////
  ///////////////////////// printing single ticket///////////////////////////////
  static Future<void> mainPageBetPrintSingleTicketReceipt(
    dynamic data,
    int gameid,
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

    for (int i = 0; i <= 9; i++) {
      String value = bet["bet$i"].toString();
      if (value != "0") {
        bets["bet$i"] = value;
        betKeys.add("$i");
        betValues.add(value);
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
                  "Fun Timer",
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
                  fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  "Ticket ID: $ticketId",
                  style: pw.TextStyle(
                      fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  serverTime,
                  style: pw.TextStyle(
                      fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  'GSTN : Under Process...',
                  style: pw.TextStyle(
                     fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  'Agent : $username',
                  style: pw.TextStyle(
                     fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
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


