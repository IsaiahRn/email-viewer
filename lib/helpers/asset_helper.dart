import 'package:flutter/services.dart';

import '../exceptions/app_exception.dart';

Future<Uint8List> loadAssetBytes(String assetPath) async {
  try {
    final data = await rootBundle.load(assetPath);
    final bytes = data.buffer.asUint8List();
    if (bytes.isEmpty) throw const AssetLoadException('Asset is empty.');
    return bytes;
  } catch (e, st) {
    throw AssetLoadException('Failed to load asset: $assetPath',
        cause: e, stackTrace: st);
  }
}
