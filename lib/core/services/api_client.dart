import 'package:http/http.dart' as http;

class ApiClient {
  const ApiClient(this.httpClient);

  final http.Client httpClient;

  Future<http.Response> get(Uri uri, {Duration? timeout}) {
    final request = httpClient.get(uri);
    return timeout == null ? request : request.timeout(timeout);
  }
}
