import 'dart:convert';
import 'api_config.dart';
import 'api_transport.dart';
import 'api_transport_stub.dart'
    if (dart.library.io) 'api_transport_io.dart';

class ApiClient {
  final String baseUrl;
  final AuthTokenProvider tokenProvider;
  final ApiTransport _transport;
  final bool liveEnabled;

  ApiClient({
    this.baseUrl = ApiConfig.baseUrl,
    AuthTokenProvider? tokenProvider,
    ApiTransport? transport,
    this.liveEnabled = ApiConfig.enableLiveApi,
  })  : tokenProvider = tokenProvider ?? SharedPrefsAuthTokenProvider(),
        _transport = transport ?? createPlatformTransport();

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    return _request('GET', path, queryParameters: queryParameters);
  }

  Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
  }) async {
    return _request('POST', path, body: body, queryParameters: queryParameters);
  }

  Future<Map<String, dynamic>> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
  }) async {
    return _request('PUT', path, body: body, queryParameters: queryParameters);
  }

  Future<Map<String, dynamic>> patch(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
  }) async {
    return _request(
      'PATCH',
      path,
      body: body,
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> delete(
    String path, {
    Map<String, String>? queryParameters,
  }) async {
    return _request('DELETE', path, queryParameters: queryParameters);
  }

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? queryParameters,
  }) async {
    if (!liveEnabled) {
      throw const ApiException(
        message: 'وضع عدم الاتصال / البيانات المحلية مفعل',
        isNetworkError: true,
      );
    }

    final uri = Uri.parse('$baseUrl$path').replace(
      queryParameters:
          queryParameters == null || queryParameters.isEmpty
              ? null
              : queryParameters,
    );

    final token = await tokenProvider.getToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };

    final response = await _transport.send(
      method: method,
      uri: uri,
      headers: headers,
      body: body != null ? jsonEncode(body) : null,
      timeout: ApiConfig.receiveTimeout,
    );

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        statusCode: response.statusCode,
        message: 'خطأ من الخادم (${response.statusCode})',
      );
    }

    if (response.body.trim().isEmpty) {
      return <String, dynamic>{};
    }

    final decoded = jsonDecode(response.body);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    return <String, dynamic>{'data': decoded};
  }
}
