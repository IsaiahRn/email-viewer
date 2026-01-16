import 'dart:typed_data';

import '../data/models/protos/email_message.pb.dart';
import 'hash_helper.dart';

Map<String, dynamic> parseAndVerifyEmail(Uint8List bytes) {
  final msg = EmailMessage.fromBuffer(bytes);

  final bodyComputed = sha256HexForString(msg.body);
  final imageComputed = sha256HexForBytes(msg.attachedImage);

  final bodyVerified =
      bodyComputed.trim().toLowerCase() == msg.bodyHash.trim().toLowerCase();
  final imageVerified =
      imageComputed.trim().toLowerCase() == msg.imageHash.trim().toLowerCase();

  return <String, dynamic>{
    'senderName': msg.senderName,
    'senderEmail': msg.senderEmailAddress,
    'subject': msg.subject,
    'body': msg.body,
    'imageBytes': Uint8List.fromList(msg.attachedImage),
    'bodyVerified': bodyVerified,
    'imageVerified': imageVerified,
    'bodyHashExpected': msg.bodyHash,
    'bodyHashComputed': bodyComputed,
    'imageHashExpected': msg.imageHash,
    'imageHashComputed': imageComputed,
  };
}
