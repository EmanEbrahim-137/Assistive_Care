import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/paginated_response.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/analytics_model.dart';

abstract class AnalyticsRepository {
  Future<RepositoryResult<AnalyticsModel>> fetchAnalytics({
    DateRangeQuery? range,
  });
}

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  static const _cacheKey = 'analytics_cache';
  static const _cacheTtl = Duration(minutes: 20);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  AnalyticsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<AnalyticsModel>> fetchAnalytics({
    DateRangeQuery? range,
  }) async {
    try {
      final json = await _apiClient.get(
        ApiConfig.analytics,
        queryParameters: range?.toQueryParameters(),
      );
      await _cache.writeJson(_cacheKey, json);
      return RepositoryResult(
        data: AnalyticsModel.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: AnalyticsModel.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }
      return RepositoryResult(
        data: AppSeedFixtures.analytics,
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }
}
