/// Excepții aruncate în stratul Data (datasource). Repository le transformă în [Failure].
sealed class AppException implements Exception {
  const AppException();
}

/// Serverul a răspuns cu alt cod decât 200.
class ServerException extends AppException {
  final int statusCode;
  const ServerException(this.statusCode);
}

/// Nu există conexiune / serverul nu poate fi atins.
class NetworkException extends AppException {
  const NetworkException();
}

/// Serverul nu a răspuns în timpul alocat.
class RequestTimeoutException extends AppException {
  const RequestTimeoutException();
}

/// Răspunsul nu este JSON valid sau nu are structura așteptată.
class ParseException extends AppException {
  final String detail;
  const ParseException(this.detail);
}
