class AppException implements Exception {
  final String message;
  final Object? cause;
  final StackTrace? stackTrace;

  const AppException(this.message, {this.cause, this.stackTrace});

  @override
  String toString() => 'AppException(message: $message, cause: $cause)';
}

class AssetLoadException extends AppException {
  const AssetLoadException(super.message, {super.cause, super.stackTrace});
}

class ParseEmailException extends AppException {
  const ParseEmailException(super.message, {super.cause, super.stackTrace});
}
