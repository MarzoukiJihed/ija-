import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../../../../utils/constants/sizes.dart';
import 'save_and_open_doc.dart';

class TicketPdfApi {
  static Future<File?> generateTicketPdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) => pw.Center(
          child: pw.Container(
            width: 350,
            padding: pw.EdgeInsets.all(ESizes.defaultSpace),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(
                width: 2,
                color: PdfColors.black,
              ),
              borderRadius: pw.BorderRadius.circular(ESizes.defaultSpace),
              color: PdfColors.white,
            ),
            child: pw.Column(
              mainAxisSize: pw.MainAxisSize.min,
              children: [
                pw.Text(
                  "Event Ticket",
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                pw.Divider(),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                // Ticket Details
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Event:",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Concert of the Year",
                      style: pw.TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Date:",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Feb 4, 2025",
                      style: pw.TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Time:",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "7:00 PM",
                      style: pw.TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Full Name:",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "John Doe",
                      style: pw.TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems),
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    pw.Text(
                      "Seat:",
                      style: pw.TextStyle(
                        fontSize: 16,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    pw.Text(
                      "Section A, Row 5, Seat 12",
                      style: pw.TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                pw.SizedBox(height: ESizes.spaceBtwItems * 2),
                
                // Optional QR Code for ticket verification
                pw.BarcodeWidget(
                  barcode: pw.Barcode.qrCode(),
                  data: 'TicketID123456',
                  width: 100,
                  height: 100,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    return await SaveAndOpenDoc.savePdf(name: "ticket.pdf", pdf: pdf);
  }
}
