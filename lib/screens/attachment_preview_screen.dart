import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:view_email/helpers/png_utils.dart';
import 'package:view_email/values/constants.dart';

import '../helpers/attachment_download_helper.dart';

class AttachmentPreviewScreen extends StatelessWidget {
  final Uint8List bytes;
  final String fileName;

  const AttachmentPreviewScreen({
    super.key,
    required this.bytes,
    required this.fileName,
  });

  static Route<void> route({
    required Uint8List bytes,
    required String fileName,
  }) {
    return MaterialPageRoute(
      builder: (_) => AttachmentPreviewScreen(bytes: bytes, fileName: fileName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dims = PngUtils.tryReadDimensions(bytes);

    return Scaffold(
      appBar: AppBar(
        title: Text(fileName),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded),
            onPressed: () => AttachmentDownloadHelper.shareBytes(
              context,
              bytes: bytes,
              fileName: fileName,
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              InteractiveViewer(
                minScale: 0.5,
                maxScale: AppConstants.twelveDimens,
                child: SizedBox(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                    child: Image.memory(
                      bytes,
                      fit: BoxFit.contain,
                      filterQuality: FilterQuality.high,
                      errorBuilder: (context, error, stack) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(
                              AppConstants.sixteenDimens,
                            ),
                            child: Text(
                              'Could not render attachment.\n$error',
                              textAlign: TextAlign.center,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                bottom: 12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.45),
                    borderRadius: BorderRadius.circular(AppConstants.tenDimens),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.tenDimens,
                      vertical: AppConstants.sixDimens,
                    ),
                    child: Text(
                      dims == null
                          ? 'bytes: ${bytes.length}'
                          : 'png: $dims • ${bytes.length} B',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: AppConstants.twelveDimens,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
