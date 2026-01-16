import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:view_email/data/models/protos/email_message.pb.dart';

/// Generates assets/sample_email.pb using a valid PNG byte payload.
/// Flags:
///   --bad-body   makes body_hash incorrect
///   --bad-image  makes image_hash incorrect
void main(List<String> args) async {
  final badBody = args.contains('--bad-body');
  final badImage = args.contains('--bad-image');

  const bodyText = '''
Hello!

This email is loaded from a local Protocol Buffers (.pb) file.

Both the body text and the attached image are verified using SHA-256.
''';

  // Valid tiny PNG (1x1) bytes.
  const tinyPngBase64 =
      'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGP4z8AAAAMBAQDJ/pLvAAAAAElFTkSuQmCC';

  final Uint8List imageBytes = Uint8List.fromList(base64Decode(tinyPngBase64));

  final bodyHash = sha256.convert(utf8.encode(bodyText)).toString();
  final imageHash = sha256.convert(imageBytes).toString();

  final msg = EmailMessage()
    ..senderName = 'Isaiah'
    ..senderEmailAddress = 'isaie@example.com'
    ..subject = 'Test – Sample Email'
    ..body = bodyText
    ..attachedImage = imageBytes
    ..bodyHash = badBody ? _flipHex(bodyHash) : bodyHash
    ..imageHash = badImage ? _flipHex(imageHash) : imageHash;

  final outFile = File('assets/sample_email.pb');
  await outFile.create(recursive: true);
  await outFile.writeAsBytes(msg.writeToBuffer(), flush: true);

  stdout.writeln('Wrote ${outFile.path}');
  stdout.writeln('badBody=$badBody badImage=$badImage');
  stdout.writeln('bodyHash=${msg.bodyHash}');
  stdout.writeln('imageHash=${msg.imageHash}');
}

String _flipHex(String hex) {
  final first = hex[0];
  final flipped = first == '0' ? '1' : '0';
  return flipped + hex.substring(1);
}
