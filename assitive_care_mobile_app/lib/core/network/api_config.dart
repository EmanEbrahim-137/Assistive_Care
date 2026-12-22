import 'package:shared_preferences/shared_preferences.dart';

class ApiConfig {
  /// Base URL for the AssistiveCare / AutiGuard backend API.
  /// Override via `--dart-define=API_BASE_URL=https://api.example.com/v1`.
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.autiguard.local/v1',
  );

  /// When true, repositories attempt live network requests before falling back
  /// to local cache / seed data.
  static const bool enableLiveApi = bool.fromEnvironment(
    'ENABLE_LIVE_API',
    defaultValue: false,
  );

  static const Duration connectTimeout = Duration(seconds: 12);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Endpoints
  static const String childStatus = '/children/current/status';
  static const String vitalsLive = '/monitoring/vitals';
  static const String vitalsThresholds = '/monitoring/thresholds';
  static const String sosTrigger = '/monitoring/sos';
  static const String alerts = '/alerts';
  static const String activitySummary = '/activity/summary';
  static const String calmingSettings = '/calming/settings';
  static const String calmingAudio = '/calming/audio';
  static const String medications = '/medications';
  static const String nutrition = '/nutrition';
  static const String assistantChat = '/assistant/chat';
  static const String analytics = '/analytics';
  static const String aacCards = '/aac/cards';
  static const String aacSync = '/aac/sync';
  static const String reports = '/reports';
  static const String seizureLogs = '/reports/seizures';
  static const String devicePushToken = '/notifications/token';
}

abstract class AuthTokenProvider {
  Future<String?> getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
}

class InMemoryAuthTokenProvider implements AuthTokenProvider {
  String? _token;

  @override
  Future<String?> getToken() async => _token;

  @override
  Future<void> saveToken(String token) async {
    _token = token;
  }

  @override
  Future<void> clearToken() async {
    _token = null;
  }
}

class SharedPrefsAuthTokenProvider implements AuthTokenProvider {
  static const _tokenKey = 'autiguard_auth_token';

  @override
  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  @override
  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  @override
  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
