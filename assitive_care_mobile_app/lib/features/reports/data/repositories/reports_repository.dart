import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/paginated_response.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/report_models.dart';

class ReportsBundle {
  final List<ReportModel> reports;
  final PaginatedResponse<SeizureLogModel> seizureLogs;

  const ReportsBundle({
    required this.reports,
    required this.seizureLogs,
  });
}

abstract class ReportsRepository {
  Future<RepositoryResult<ReportsBundle>> fetchReports({
    DateRangeQuery query = const DateRangeQuery(page: 1, limit: 20),
  });
  Future<ReportModel> generateReport({
    required String title,
    required String type,
    DateTime? fromDate,
    DateTime? toDate,
  });
  Future<String> exportReportFile({
    required String format,
    DateTime? fromDate,
    DateTime? toDate,
  });
}

class ReportsRepositoryImpl implements ReportsRepository {
  static const _cacheKey = 'reports_bundle_cache';
  static const _cacheTtl = Duration(minutes: 20);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  ReportsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<ReportsBundle>> fetchReports({
    DateRangeQuery query = const DateRangeQuery(page: 1, limit: 20),
  }) async {
    try {
      final reportsJson = await _apiClient.get(ApiConfig.reports);
      final logsJson = await _apiClient.get(
        ApiConfig.seizureLogs,
        queryParameters: query.toQueryParameters(),
      );
      await _cache.writeJson(_cacheKey, {
        'reports': reportsJson['items'] ?? const [],
        'seizureLogs': logsJson,
      });

      final reports = (reportsJson['items'] as List<dynamic>? ?? const [])
          .map((e) => ReportModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
      final logs = PaginatedResponse.fromJson(logsJson, SeizureLogModel.fromJson);

      return RepositoryResult(
        data: ReportsBundle(reports: reports, seizureLogs: logs),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        final reports = (cached.data['reports'] as List<dynamic>? ?? const [])
            .map(
              (e) => ReportModel.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        final logs = PaginatedResponse.fromJson(
          Map<String, dynamic>.from(cached.data['seizureLogs'] as Map),
          SeizureLogModel.fromJson,
        );
        return RepositoryResult(
          data: ReportsBundle(reports: reports, seizureLogs: logs),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      final allLogs = AppSeedFixtures.seizureLogs();
      final filteredLogs = allLogs.where((log) {
        if (query.fromDate != null && log.dateObj.isBefore(query.fromDate!)) {
          return false;
        }
        if (query.toDate != null && log.dateObj.isAfter(query.toDate!)) {
          return false;
        }
        return true;
      }).toList();

      final start = (query.page - 1) * query.limit;
      final pageItems = start >= filteredLogs.length
          ? <SeizureLogModel>[]
          : filteredLogs.skip(start).take(query.limit).toList();

      return RepositoryResult(
        data: ReportsBundle(
          reports: AppSeedFixtures.reports(),
          seizureLogs: PaginatedResponse<SeizureLogModel>(
            items: pageItems,
            page: query.page,
            limit: query.limit,
            total: filteredLogs.length,
            hasMore: start + pageItems.length < filteredLogs.length,
          ),
        ),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<ReportModel> generateReport({
    required String title,
    required String type,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    final fallback = ReportModel(
      id: 'rep_${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      date: DateTime.now(),
      type: type,
    );
    try {
      final json = await _apiClient.post(
        ApiConfig.reports,
        body: {
          'title': title,
          'type': type,
          if (fromDate != null) 'from': fromDate.toIso8601String(),
          if (toDate != null) 'to': toDate.toIso8601String(),
        },
      );
      return ReportModel.fromJson(json);
    } catch (_) {
      return fallback;
    }
  }

  @override
  Future<String> exportReportFile({
    required String format,
    DateTime? fromDate,
    DateTime? toDate,
  }) async {
    try {
      final json = await _apiClient.post(
        '${ApiConfig.reports}/export',
        body: {
          'format': format,
          if (fromDate != null) 'from': fromDate.toIso8601String(),
          if (toDate != null) 'to': toDate.toIso8601String(),
        },
      );
      return json['fileName'] as String? ?? 'autiguard_report.$format';
    } catch (_) {
      return 'autiguard_report_${DateTime.now().millisecondsSinceEpoch}.$format';
    }
  }
}
