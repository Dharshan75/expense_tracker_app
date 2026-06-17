import 'dart:io';

import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/expense.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:open_filex/open_filex.dart';
class ReportService {
  Future<void> exportPdf(
      List<Expense> expenses) async {

    final pdf = pw.Document();

    double total = 0;

    for (var expense in expenses) {
      total += expense.amount;
    }

    final today = DateTime.now();

    pdf.addPage(

      pw.Page(

        build: (context) {

          return pw.Column(

            crossAxisAlignment:
            pw.CrossAxisAlignment.start,

            children: [

              pw.Container(

                width: double.infinity,

                padding: const pw.EdgeInsets.all(20),

                color: PdfColors.deepPurple,

                child: pw.Column(

                  crossAxisAlignment:
                  pw.CrossAxisAlignment.start,

                  children: [

                    pw.Text(

                      "UXIFY Expense Report",

                      style: pw.TextStyle(

                        color: PdfColors.white,
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,

                      ),

                    ),

                    pw.SizedBox(height: 8),

                    pw.Text(

                      "Generated on: "
                          "${today.day}-${today.month}-${today.year}",

                      style: const pw.TextStyle(
                        color: PdfColors.white,
                      ),

                    ),

                  ],

                ),

              ),

              pw.SizedBox(height: 25),

              pw.Row(

                mainAxisAlignment:
                pw.MainAxisAlignment.spaceBetween,

                children: [

                  pw.Text(
                    "Expense",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                  pw.Text(
                    "Category",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                  pw.Text(
                    "Amount",
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),

                ],

              ),

              pw.Divider(),

              ...expenses.map(

                    (expense) => pw.Padding(

                  padding:
                  const pw.EdgeInsets.only(bottom: 10),

                  child: pw.Row(

                    mainAxisAlignment:
                    pw.MainAxisAlignment.spaceBetween,

                    children: [

                      pw.Text(expense.title),

                      pw.Text(expense.category),

                      pw.Text(
                        "Rs.${expense.amount.toStringAsFixed(0)}",
                      ),

                    ],

                  ),

                ),

              ),

              pw.Spacer(),

              pw.SizedBox(height: 40),

              pw.Divider(),

              pw.SizedBox(height: 25),

              pw.Text(
                "Total Expense: Rs.${total.toStringAsFixed(0)}",

                style: pw.TextStyle(

                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,

                ),

              ),

            ],

          );

        },

      ),

    );

    final directory =
    await getApplicationDocumentsDirectory();

    final file = File(
      "${directory.path}/expense_report.pdf",
    );

    await file.writeAsBytes(
      await pdf.save(),
    );

    print("PDF created successfully");
    print(file.path);

    final result = await OpenFilex.open(file.path);

    print("OPEN RESULT:");
    print(result.type);
    print(result.message);

  }
  Future<void> exportCsv(
      List<Expense> expenses) async {

    try {

      print("Step 1");

      List<List<dynamic>> rows = [];

      rows.add([
        "Title",
        "Category",
        "Amount",
      ]);

      for (var expense in expenses) {

        rows.add([

          expense.title,
          expense.category,
          expense.amount,

        ]);

      }

      print("Step 2");

      String csv =
      const ListToCsvConverter().convert(rows);

      print("Step 3");

      final directory =
      await getApplicationDocumentsDirectory();

      print(directory.path);

      final file = File(
        "${directory.path}/expenses.csv",
      );

      await file.writeAsString(csv);
      await OpenFilex.open(file.path);
      print("Step 4");

      print("CSV created successfully");
      print(file.path);

      print("Step 5");

    } catch (e) {

      print("EXPORT ERROR:");
      print(e);

    }

  }
  Future<Directory> getUxifyDirectory() async {

    await Permission.storage.request();

    final directory =
    Directory("/storage/emulated/0/Download/UXIFY");

    if (!await directory.exists()) {

      await directory.create(
        recursive: true,
      );

    }

    return directory;

  }
}