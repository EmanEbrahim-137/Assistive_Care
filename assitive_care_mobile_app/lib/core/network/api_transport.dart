class ApiException implements Exception {
  final int? statusCode;
  final String message;
  final bool isNetworkError;

  const ApiException({
    required this.message,
    this.statusCode,
    this.isNetworkError = false,
  });

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class RawHttpResponse {
  final int statusCode;
  final String body;

  const RawHttpResponse({required this.statusCode, required this.body});
}

abstract class ApiTransport {
  Future<RawHttpResponse> send({
    required String method,
    required Uri uri,
    required Map<String, String> headers,
    String? body,
    Duration timeout = const Duration(seconds: 12),
  });
}
