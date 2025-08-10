import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class CArd16NetToPayPrint {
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
            padding: pw.EdgeInsets.only(left: -35, top: -30),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  margin: pw.EdgeInsets.only(right: 2),
                  width: 50,
                  height: 30,
                  decoration: pw.BoxDecoration(
                    shape: pw.BoxShape.circle,
                    border: pw.Border.all(color: PdfColors.black, width: 4),
                  ),
                  child: pw.Center(
                    child: pw.Text(
                      "Diamond",
                      style: pw.TextStyle(
                        color: PdfColors.black,
                        fontWeight: pw.FontWeight.bold,
                        fontSize: 10,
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
                fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Divider(),
                pw.SizedBox(height: 1),
               pw.Text(
                'PLAY:                  ${playPoint.toString()}',
                style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
              ),
                pw.SizedBox(height: 5),
           
                pw.Text(
                  'WIN:                      $winAmount',
                  style: pw.TextStyle(
                     fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 5),
                pw.Text(
                  'Commission:       $commission',
                  style: pw.TextStyle(
                      fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
             
                pw.SizedBox(height: 1),
                pw.Divider(),
                pw.SizedBox(height: 3),
                pw.Text(
                  'Outstanding        $nettopay',
                  style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 1),
                pw.Text(
                  '$serverTime',
                  style: pw.TextStyle(
                      fontSize: 9,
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

