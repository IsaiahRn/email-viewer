import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class AttachmentDownloadHelper {
  static Future<File> writeToTemp(Uint8List bytes, String fileName) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  /// “Download” via OS share sheet (user can save to Files/Downloads depending on OS).
  static Future<void> shareBytes(
    BuildContext context, {
    required Uint8List bytes,
    required String fileName,
  }) async {
    try {
      final file = await writeToTemp(bytes, fileName);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: fileName,
      );
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save/share attachment: $e')),
      );
    }
  }
}
