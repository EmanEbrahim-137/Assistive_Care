import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/paginated_response.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/alert_model.dart';

abstract class AlertsRepository {
  Future<RepositoryResult<PaginatedResponse<AlertModel>>> fetchAlerts({
    DateRangeQuery query = const DateRangeQuery(page: 1, limit: 10),
  });
  Future<void> acknowledgeAlert(String alertId);
  Future<void> submitFeedback({
    required String alertId,
    required bool isAccurate,
    required String actualState,
  });
  Future<void> dismissAlert(String alertId);
}

class AlertsRepositoryImpl implements AlertsRepository {
  static const _cacheKey = 'alerts_list_cache';
  static const _cacheTtl = Duration(minutes: 10);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  AlertsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<PaginatedResponse<AlertModel>>> fetchAlerts({
    DateRangeQuery query = const DateRangeQuery(page: 1, limit: 10),
  }) async {
    try {
      final json = await _apiClient.get(
        ApiConfig.alerts,
        queryParameters: query.toQueryParameters(),
      );
      await _cache.writeJson(_cacheKey, json);
      return RepositoryResult(
        data: PaginatedResponse.fromJson(json, AlertModel.fromJson),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: PaginatedResponse.fromJson(cached.data, AlertModel.fromJson),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      final allAlerts = AppSeedFixtures.alerts();
      final filtered = allAlerts.where((a) {
        if (query.fromDate != null && a.createdAt.isBefore(query.fromDate!)) {
          return false;
        }
        if (query.toDate != null && a.createdAt.isAfter(query.toDate!)) {
          return false;
        }
        return true;
      }).toList();

      final start = (query.page - 1) * query.limit;
      final pageItems = start >= filtered.length
          ? <AlertModel>[]
          : filtered.skip(start).take(query.limit).toList();
      final pagePayload = PaginatedResponse<AlertModel>(
        items: pageItems,
        page: query.page,
        limit: query.limit,
        total: filtered.length,
        hasMore: start + pageItems.length < filtered.length,
      );

      return RepositoryResult(
        data: pagePayload,
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<void> acknowledgeAlert(String alertId) async {
    try {
      await _apiClient.patch(
        '${ApiConfig.alerts}/$alertId/acknowledge',
        body: {'isAcknowledged': true, 'isRead': true},
      );
    } catch (_) {}
  }

  @override
  Future<void> submitFeedback({
    required String alertId,
    required bool isAccurate,
    required String actualState,
  }) async {
    try {
      await _apiClient.post(
        '${ApiConfig.alerts}/$alertId/feedback',
        body: {
          'isAccurate': isAccurate,
          'actualChildState': actualState,
        },
      );
    } catch (_) {}
  }

  @override
  Future<void> dismissAlert(String alertId) async {
    try {
      await _apiClient.delete('${ApiConfig.alerts}/$alertId');
    } catch (_) {}
  }
}
