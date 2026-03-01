import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:pdf/widgets.dart';

class SaveAndOpenDoc {
  static Future<File?> savePdf({
    required String name,
    required Document pdf,
  }) async {
    try {
      String? fLocation = await FilePicker.platform.getDirectoryPath();
      

      if (fLocation == null) {
        debugPrint("No file selected");
        return null;
      }
      

      var file = File('$fLocation/$name');
      await file.writeAsBytes(await pdf.save());

      String finalPath = file.path;
      int counter = 1;
      
      while (await File(finalPath).exists()) {
        final lastDot = name.lastIndexOf('.');
        final fileName = name.substring(0, lastDot);
        final extension = name.substring(lastDot);
        finalPath = '$fLocation/$fileName($counter)$extension';
        counter++;
      }

      file = File(finalPath);
      await file.writeAsBytes(await pdf.save());
      
      debugPrint('${file.path}/$name');

      return file;
    } catch (e) {
      debugPrint("Error saving the file: $e");
      
      return null; 
    }
  }

  static Future<void> openPdf(File file) async {
    final url = file.path;
    await OpenFile.open(url);
  }
}