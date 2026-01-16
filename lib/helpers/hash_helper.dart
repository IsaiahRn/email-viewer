import 'dart:convert';
import 'package:crypto/crypto.dart';

String sha256HexForBytes(List<int> bytes) => sha256.convert(bytes).toString();

String sha256HexForString(String s) => sha256HexForBytes(utf8.encode(s));
