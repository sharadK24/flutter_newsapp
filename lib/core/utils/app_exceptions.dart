class AppException implements Exception {
  final String message;
  AppException(this.message);
}

class FetchDataException extends AppException {
  FetchDataException(String message) : super(message);
}
