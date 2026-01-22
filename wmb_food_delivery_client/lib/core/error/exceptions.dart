class ServerException implements Exception {
  final String? message;
  const ServerException([this.message]);

  @override
  String toString() => message ?? 'Server error occurred';
}

class AuthException implements Exception {
  final String message;
  const AuthException(this.message);

  @override
  String toString() => message;
}

class NoInternetException implements Exception {
  const NoInternetException();

  @override
  String toString() => 'No internet connection';
}
