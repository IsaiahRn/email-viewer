import 'dart:typed_data';

import '../enums/verification_status.dart';

class EmailViewData {
  final String senderName;
  final String senderEmail;
  final String subject;
  final String body;
  final Uint8List attachedImage;

  final VerificationStatus bodyVerification;
  final VerificationStatus imageVerification;

  final String bodyHashExpected;
  final String bodyHashComputed;
  final String imageHashExpected;
  final String imageHashComputed;

  const EmailViewData({
    required this.senderName,
    required this.senderEmail,
    required this.subject,
    required this.body,
    required this.attachedImage,
    required this.bodyVerification,
    required this.imageVerification,
    required this.bodyHashExpected,
    required this.bodyHashComputed,
    required this.imageHashExpected,
    required this.imageHashComputed,
  });
}
