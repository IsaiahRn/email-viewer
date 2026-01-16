import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:view_email/screens/attachment_preview_screen.dart';

import '../../data/enums/verification_status.dart';
import '../../data/models/email_view_data.dart';
import '../../helpers/attachment_download_helper.dart';
import '../../values/constants.dart';
import '../generic/section_header.dart';
import '../generic/verified_badge.dart';

class EmailAttachmentCard extends StatelessWidget {
  final EmailViewData email;
  final String title;
  final String verifiedLabel;
  final String failedLabel;
  final String attachmentHiddenLabel;
  final String imageDecodeErrorLabel;

  const EmailAttachmentCard({
    super.key,
    required this.email,
    required this.title,
    required this.verifiedLabel,
    required this.failedLabel,
    required this.attachmentHiddenLabel,
    required this.imageDecodeErrorLabel,
  });

  String _formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    final kb = bytes / 1024.0;
    if (kb < 1024) return '${kb.toStringAsFixed(0)} KB';
    final mb = kb / 1024.0;
    return '${mb.toStringAsFixed(1)} MB';
  }

  @override
  Widget build(BuildContext context) {
    final isVerified = email.imageVerification == VerificationStatus.verified;

    const fileName = 'sample.png';
    final bytes = Uint8List.fromList(email.attachedImage);
    final sizeLabel = _formatBytes(bytes.length);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.forteenDimens),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.forteenDimens),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: title,
              trailing: VerifiedBadge(
                status: email.imageVerification,
                verifiedLabel: verifiedLabel,
                failedLabel: failedLabel,
              ),
            ),
            const SizedBox(height: AppConstants.twelveDimens),
            if (!isVerified)
              Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: AppConstants.eighteenDimens),
                child: Text(attachmentHiddenLabel),
              )
            else ...[
              Row(
                children: [
                  Icon(
                    Icons.attachment_rounded,
                    size: AppConstants.eighteenDimens,
                    color: Theme.of(context).hintColor,
                  ),
                  const SizedBox(width: AppConstants.sixDimens),
                  Text(
                    '1 ${title.toLowerCase()} ($sizeLabel)',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.tenDimens),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _AttachmentTile(
                      fileName: fileName,
                      sizeLabel: sizeLabel,
                      onOpen: () {
                        Navigator.of(context).push(
                          AttachmentPreviewScreen.route(
                            bytes: bytes,
                            fileName: fileName,
                          ),
                        );
                      },
                      onDownload: () => AttachmentDownloadHelper.shareBytes(
                        context,
                        bytes: bytes,
                        fileName: fileName,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final String fileName;
  final String sizeLabel;
  final VoidCallback onOpen;
  final VoidCallback onDownload;

  const _AttachmentTile({
    required this.fileName,
    required this.sizeLabel,
    required this.onOpen,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(AppConstants.twelveDimens),
      child: Container(
        width: 230,
        margin: const EdgeInsets.only(right: AppConstants.twelveDimens),
        padding: const EdgeInsets.all(AppConstants.tenDimens),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.twelveDimens),
          border: Border.all(color: Colors.black12),
          color: Theme.of(context).cardColor,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppConstants.tenDimens),
                color: Theme.of(context).colorScheme.primary.withOpacity(0.10),
              ),
              child: Icon(
                Icons.image_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: AppConstants.tenDimens),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sizeLabel,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onDownload,
              icon: const Icon(Icons.download_rounded),
              tooltip: 'Download',
            ),
          ],
        ),
      ),
    );
  }
}
