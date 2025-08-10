import 'package:diamond/features/card12/card12game/car12print/single_bet_receipt_card12.dart';
import 'package:diamond/features/daskadam/print_receipt_code/acccount_main_page_bet_print.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

Future<void> card12CounterSalePrintReceipt(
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
                      fontSize: 10.5,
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

              pw.SizedBox(height: 5),
              pw.Text(
                gamename,
                style: pw.TextStyle(
                 fontSize: 9,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                'Counter Sale',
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
              // pw.Text('WIN:       ${winAmount.toString()}',
              //     style: pw.TextStyle(
              //       fontSize: 8,
              //       fontWeight: pw.FontWeight.bold,
              //     )),
              pw.Text(
                'WIN:                     ${((int.tryParse(winAmount.toString()) ?? 0) == 0 ? '0' : winAmount.toString())}',
                style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
              ),

              pw.SizedBox(height: 1),
              pw.Divider(),
              pw.SizedBox(height: 3),
              // pw.Text(
              //     'Outstanding        ${((int.parse(playPoint.toString())) - (int.parse(winAmount.toString()))).toString()}',
              //     style: pw.TextStyle(
              //       fontSize: 8,
              //       fontWeight: pw.FontWeight.bold,
              //     )),
              pw.Text(
                'Outstanding        ${((int.tryParse(playPoint.toString()) ?? 0) - (int.tryParse(winAmount.toString()) ?? 0)).toString()}',
                style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
                  ),
              ),

              pw.SizedBox(height: 1),
              pw.Text(
                '$serverTime',
                style: pw.TextStyle(
                    fontSize: 9,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.black,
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
