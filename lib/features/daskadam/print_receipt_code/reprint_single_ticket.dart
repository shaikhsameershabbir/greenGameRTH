import 'dart:io';

import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:diamond/features/utils/constants/const.dart';
import 'package:path_provider/path_provider.dart';
import 'package:printing/printing.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:barcode/barcode.dart';

class ReprintSingleTicket {
  static Future<void> printSingleTicketReceipt(dynamic data) async {
    final pdf = pw.Document();

    ////////////////////////////////////////////////////////////////////
    // Extract values and store them as strings
    String success = data["status"].toString();
    // String message = data["message"].toString();

    // Extract bet details (assuming there's only one bet in the list)
    var bet = data["bets"].first;

    String drawTime = bet["drawTime"].toString();
    String drawDate = "${formatDate(bet["drawDate"])} $drawTime";
    String betTotal = bet["betTotal"].toString();
    String winAmount = bet["winAmount"].toString();
    String confirmTime = getCurrentDateTime();
    String userId = bet["userId"].toString();
    String username =
        bet["username"][0].toString() + bet["username"].toString().substring(1);

    Map<String, String> bets = {};
    List<String> betKeys = [];
    List<String> betValues = [];

    // Manually adding bet values since no loop is needed
    for (int i = 1; i <= 12; i++) {
      String value = bet["bet$i"].toString();
      if (value != "0") {
        bets["bet$i"] = value;
        betKeys.add("$i");
        betValues.add(value);
      } else {
        betKeys.add("");
        betValues.add('');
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

    ////////////////////////////////////////////////////////////////////

    // Generate Barcode SVG
    final Barcode code128 = Barcode.code39();
    final String svg = code128.toSvg(
      bet["ticketId"].toString(),
      width: 100,
      height: 50,
      drawText: false,
    );

    // Save Barcode SVG to local storage
    final directory = await getApplicationDocumentsDirectory();
    final filePath = "${directory.path}/barcode.svg";
    final file = File(filePath);
    await file.writeAsString(svg);

    pdf.addPage(
      pw.Page(
        build: (pw.Context context) {
          return pw.Padding(
            padding: pw.EdgeInsets.only(left: -40, top: -50),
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
                      "Fun Game Asia",
                      style: pw.TextStyle(
                        fontSize: 8,
                        fontWeight: pw.FontWeight.bold,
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
                pw.Text(
                  '10 Ka Dam',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Draw : $drawDate',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),

                // Table layout for bets
                pw.Container(
                  width: 90,
                  height: 10,
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'No',
                        style: pw.TextStyle(
                          fontSize: 7,
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.black,
                        ),
                      ),
                      pw.Text(
                        'qty',
                        style: pw.TextStyle(
                          fontSize: 7,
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

                // Print the points
                pw.Text(
                  'Points : $betTotal',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),

                // Print ticketId, confirm time, and other details
                pw.Text(
                  bet["ticketId"].toString(),
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),

                pw.Text(
                  confirmTime,
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),

                pw.Text(
                  'GSTN : Under Process...',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),

                pw.Text(
                  'Agent : $username',
                  style: pw.TextStyle(
                    fontSize: 8,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Container(
                  margin: pw.EdgeInsets.only(left: 2),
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

    bets = {};
    betKeys = [];
    betValues = [];
    bet = [];
    betRows = [];

    // await Printing.layoutPdf(
    //   onLayout: (PdfPageFormat format) async => pdf.save(),
    // );
  }
}
