import '../../../../core/device/device_data_source.dart';
import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/vital_thresholds_model.dart';

class MonitoringSnapshot {
  final WatchVitalsPacket vitals;
  final VitalThresholdsModel thresholds;

  const MonitoringSnapshot({
    required this.vitals,
    required this.thresholds,
  });

  factory MonitoringSnapshot.fromJson(Map<String, dynamic> json) {
    return MonitoringSnapshot(
      vitals: WatchVitalsPacket.fromJson(
        Map<String, dynamic>.from(json['vitals'] as Map),
      ),
      thresholds: json['thresholds'] != null
          ? VitalThresholdsModel.fromJson(
              Map<String, dynamic>.from(json['thresholds'] as Map),
            )
          : AppSeedFixtures.defaultVitalThresholds,
    );
  }

  Map<String, dynamic> toJson() => {
        'vitals': vitals.toJson(),
        'thresholds': thresholds.toJson(),
      };
}

abstract class MonitoringRepository {
  Stream<WatchVitalsPacket> get vitalsStream;
  Future<RepositoryResult<MonitoringSnapshot>> fetchSnapshot();
  Future<void> updateThresholds(VitalThresholdsModel thresholds);
  Future<void> sendSos();
}

class MonitoringRepositoryImpl implements MonitoringRepository {
  static const _cacheKey = 'monitoring_snapshot_cache';
  static const _cacheTtl = Duration(minutes: 5);

  final ApiClient _apiClient;
  final LocalCacheService _cache;
  final DeviceDataSource _deviceDataSource;

  MonitoringRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
    DeviceDataSource? deviceDataSource,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService(),
        _deviceDataSource = deviceDataSource ?? SimulatedCareWatchDataSource();

  @override
  Stream<WatchVitalsPacket> get vitalsStream => _deviceDataSource.vitalsStream;

  @override
  Future<RepositoryResult<MonitoringSnapshot>> fetchSnapshot() async {
    try {
      final json = await _apiClient.get(ApiConfig.vitalsLive);
      await _cache.writeJson(_cacheKey, json);
      return RepositoryResult(
        data: MonitoringSnapshot.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: MonitoringSnapshot.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      final packet = await _deviceDataSource.readLatestVitals();
      return RepositoryResult(
        data: MonitoringSnapshot(
          vitals: packet,
          thresholds: AppSeedFixtures.defaultVitalThresholds,
        ),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<void> updateThresholds(VitalThresholdsModel thresholds) async {
    try {
      await _apiClient.put(
        ApiConfig.vitalsThresholds,
        body: thresholds.toJson(),
      );
    } catch (_) {}
  }

  @override
  Future<void> sendSos() async {
    await _deviceDataSource.sendSosSignal();
    try {
      await _apiClient.post(
        ApiConfig.sosTrigger,
        body: {'timestamp': DateTime.now().toIso8601String()},
      );
    } catch (_) {}
  }
}
