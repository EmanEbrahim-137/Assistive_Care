import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/home_summary_model.dart';

abstract class HomeRepository {
  Future<RepositoryResult<HomeSummaryModel>> fetchHomeSummary();
}

class HomeRepositoryImpl implements HomeRepository {
  static const _cacheKey = 'home_summary_cache';
  static const _cacheTtl = Duration(minutes: 10);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  HomeRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<HomeSummaryModel>> fetchHomeSummary() async {
    try {
      final json = await _apiClient.get(ApiConfig.childStatus);
      await _cache.writeJson(_cacheKey, json);
      return RepositoryResult(
        data: HomeSummaryModel.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: HomeSummaryModel.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      return RepositoryResult(
        data: AppSeedFixtures.homeSummary(),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }
}
