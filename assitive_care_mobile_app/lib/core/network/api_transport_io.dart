import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'api_transport.dart';

class PlatformApiTransport implements ApiTransport {
  @override
  Future<RawHttpResponse> send({
    required String method,
    required Uri uri,
    required Map<String, String> headers,
    String? body,
    Duration timeout = const Duration(seconds: 12),
  }) async {
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.openUrl(method, uri).timeout(timeout);
      headers.forEach(request.headers.set);
      if (body != null) {
        request.add(utf8.encode(body));
      }
      final response = await request.close().timeout(timeout);
      final responseBody =
          await response.transform(utf8.decoder).join().timeout(timeout);
      return RawHttpResponse(
        statusCode: response.statusCode,
        body: responseBody,
      );
    } on SocketException catch (e) {
      throw ApiException(
        message: 'تعذر الاتصال بالخادم: ${e.message}',
        isNetworkError: true,
      );
    } on TimeoutException {
      throw const ApiException(
        message: 'انتهت مهلة الاتصال بالخادم',
        isNetworkError: true,
      );
    } finally {
      client.close(force: true);
    }
  }
}

ApiTransport createPlatformTransport() => PlatformApiTransport();
