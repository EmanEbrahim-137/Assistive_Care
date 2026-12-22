import '../../../../core/device/device_data_source.dart';
import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/calming_settings_model.dart';

abstract class CalmingSettingsRepository {
  Future<RepositoryResult<CalmingSettingsModel>> fetchSettings();
  Future<void> saveSettings(CalmingSettingsModel settings);
}

class CalmingSettingsRepositoryImpl implements CalmingSettingsRepository {
  static const _cacheKey = 'calming_settings_cache';
  static const _cacheTtl = Duration(hours: 12);

  final ApiClient _apiClient;
  final LocalCacheService _cache;
  final DeviceDataSource _deviceDataSource;

  CalmingSettingsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
    DeviceDataSource? deviceDataSource,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService(),
        _deviceDataSource = deviceDataSource ?? SimulatedCareWatchDataSource();

  @override
  Future<RepositoryResult<CalmingSettingsModel>> fetchSettings() async {
    try {
      final json = await _apiClient.get(ApiConfig.calmingSettings);
      await _cache.writeJson(_cacheKey, json);
      return RepositoryResult(
        data: CalmingSettingsModel.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: CalmingSettingsModel.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }
      return RepositoryResult(
        data: AppSeedFixtures.calmingSettings,
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<void> saveSettings(CalmingSettingsModel settings) async {
    await _cache.writeJson(_cacheKey, settings.toJson());
    await _deviceDataSource.pushCalmingSettings(settings.toJson());
    try {
      await _apiClient.put(
        ApiConfig.calmingSettings,
        body: settings.toJson(),
      );
    } catch (_) {}
  }
}
