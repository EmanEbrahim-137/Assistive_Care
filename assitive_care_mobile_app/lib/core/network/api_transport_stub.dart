import 'api_transport.dart';

class StubApiTransport implements ApiTransport {
  @override
  Future<RawHttpResponse> send({
    required String method,
    required Uri uri,
    required Map<String, String> headers,
    String? body,
    Duration timeout = const Duration(seconds: 12),
  }) async {
    throw const ApiException(
      message: 'النقل الشبكي المباشر غير مفعّل في هذا الوضع',
      isNetworkError: true,
    );
  }
}

ApiTransport createPlatformTransport() => StubApiTransport();
