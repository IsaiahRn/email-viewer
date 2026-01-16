import 'dart:typed_data';

class PngDimensions {
  final int width;
  final int height;
  const PngDimensions(this.width, this.height);

  @override
  String toString() => '$width×$height';
}

class PngUtils {
  static const List<int> _sig = [
    0x89,
    0x50,
    0x4E,
    0x47,
    0x0D,
    0x0A,
    0x1A,
    0x0A
  ];

  /// Reads width/height from a PNG IHDR chunk.
  /// Returns null if bytes are not a PNG or too short.
  static PngDimensions? tryReadDimensions(Uint8List bytes) {
    if (bytes.length < 24) return null;

    for (int i = 0; i < 8; i++) {
      if (bytes[i] != _sig[i]) return null;
    }

    // PNG signature (8) + length (4) + type (4) = 16. IHDR data starts at 16.
    // Width: bytes 16..19 (big endian), Height: bytes 20..23 (big endian)
    final w = _readBe32(bytes, 16);
    final h = _readBe32(bytes, 20);
    if (w <= 0 || h <= 0) return null;
    return PngDimensions(w, h);
  }

  static int _readBe32(Uint8List b, int offset) {
    return (b[offset] << 24) |
        (b[offset + 1] << 16) |
        (b[offset + 2] << 8) |
        (b[offset + 3]);
  }
}
