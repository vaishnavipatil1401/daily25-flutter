class ServerException implements Exception {
  const ServerException([this.message = 'Unable to load recommendations']);

  final String message;

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  const NetworkException([
    this.message = 'Please check your internet connection',
  ]);

  final String message;

  @override
  String toString() => message;
}

class TimeoutException implements Exception {
  const TimeoutException([
    this.message = 'The request timed out. Please try again',
  ]);

  final String message;
}

class ParsingException implements Exception {
  const ParsingException([this.message = 'Invalid recommendations response']);

  final String message;
}
