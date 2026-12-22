import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/paginated_response.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/activity_health_model.dart';

abstract class ActivityHealthRepository {
  Future<RepositoryResult<ActivityHealthModel>> fetchSummary({
    required String period,
    DateRangeQuery? range,
  });
}

class ActivityHealthRepositoryImpl implements ActivityHealthRepository {
  static const _cachePrefix = 'activity_health_cache_';
  static const _cacheTtl = Duration(minutes: 15);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  ActivityHealthRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<ActivityHealthModel>> fetchSummary({
    required String period,
    DateRangeQuery? range,
  }) async {
    final cacheKey = '$_cachePrefix$period';
    try {
      final json = await _apiClient.get(
        ApiConfig.activitySummary,
        queryParameters: {
          'period': period,
          ...?range?.toQueryParameters(),
        },
      );
      await _cache.writeJson(cacheKey, json);
      return RepositoryResult(
        data: ActivityHealthModel.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: ActivityHealthModel.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      return RepositoryResult(
        data: AppSeedFixtures.activitySummary(period),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }
}
