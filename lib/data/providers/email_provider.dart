import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../exceptions/app_exception.dart';
import '../../helpers/asset_helper.dart';
import '../../helpers/email_parser.dart';
import '../enums/verification_status.dart';
import '../models/email_view_data.dart';

const _assetPath = 'assets/sample_email.pb';

final emailViewProvider = FutureProvider<EmailViewData>((ref) async {
  try {
    final pbBytes = await loadAssetBytes(_assetPath);
    final map = await compute(parseAndVerifyEmail, pbBytes);

    return EmailViewData(
      senderName: map['senderName'] as String,
      senderEmail: map['senderEmail'] as String,
      subject: map['subject'] as String,
      body: map['body'] as String,
      attachedImage: map['imageBytes'] as Uint8List,
      bodyVerification: (map['bodyVerified'] as bool)
          ? VerificationStatus.verified
          : VerificationStatus.failed,
      imageVerification: (map['imageVerified'] as bool)
          ? VerificationStatus.verified
          : VerificationStatus.failed,
      bodyHashExpected: map['bodyHashExpected'] as String,
      bodyHashComputed: map['bodyHashComputed'] as String,
      imageHashExpected: map['imageHashExpected'] as String,
      imageHashComputed: map['imageHashComputed'] as String,
    );
  } catch (e, st) {
    if (e is AppException) rethrow;

    throw ParseEmailException(
      'Failed to parse/verify email.',
      cause: e,
      stackTrace: st,
    );
  }
});
