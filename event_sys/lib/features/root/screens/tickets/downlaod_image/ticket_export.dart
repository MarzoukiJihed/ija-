import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class TicketExporter {
  static Future<void> exportTicketAsImage(GlobalKey key) async {
    try {
      // Capture the widget as an image
      RenderRepaintBoundary boundary =
          key.currentContext!.findRenderObject() as RenderRepaintBoundary;

      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();

      // Ask the user where to save the file
      String? filePath = await FilePicker.platform.saveFile(
        dialogTitle: 'Save Ticket Image',
        fileName: 'ticket.png',
        type: FileType.custom,
        allowedExtensions: ['png'],
      );

      if (filePath != null) {
        final file = File(filePath);
        await file.writeAsBytes(pngBytes);

        debugPrint('✅ Ticket image saved at: $filePath');
      } else {
        debugPrint('❌ Save cancelled by user.');
      }
    } catch (e) {
      debugPrint('❌ Error exporting ticket as image: $e');
    }
  }
}
