import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/medication_model.dart';
import '../models/nutrition_models.dart';

abstract class AssistantMedicationsRepository {
  Future<RepositoryResult<List<MedicationModel>>> fetchMedications();
  Future<MedicationModel> addMedication(MedicationModel medication);
  Future<void> toggleMedicationTaken(String medicationId, bool isTaken);
  Future<void> deleteMedication(String medicationId);
  Future<RepositoryResult<NutritionSnapshotModel>> fetchNutrition();
  Future<void> markMealEaten(String mealId);
  Future<void> updateWaterIntake(int cups);
}

class AssistantMedicationsRepositoryImpl
    implements AssistantMedicationsRepository {
  static const _medsCacheKey = 'medications_cache';
  static const _nutritionCacheKey = 'nutrition_cache';
  static const _cacheTtl = Duration(minutes: 15);

  final ApiClient _apiClient;
  final LocalCacheService _cache;

  AssistantMedicationsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService();

  @override
  Future<RepositoryResult<List<MedicationModel>>> fetchMedications() async {
    try {
      final json = await _apiClient.get(ApiConfig.medications);
      await _cache.writeJson(_medsCacheKey, json);
      final list = (json['items'] as List<dynamic>? ?? const [])
          .map(
            (e) => MedicationModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
      return RepositoryResult(
        data: list,
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_medsCacheKey);
      if (cached != null) {
        final list = (cached.data['items'] as List<dynamic>? ?? const [])
            .map(
              (e) => MedicationModel.fromJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList();
        return RepositoryResult(
          data: list,
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      return RepositoryResult(
        data: AppSeedFixtures.medications(),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<MedicationModel> addMedication(MedicationModel medication) async {
    try {
      final json = await _apiClient.post(
        ApiConfig.medications,
        body: medication.toJson(),
      );
      return MedicationModel.fromJson(json);
    } catch (_) {
      return medication;
    }
  }

  @override
  Future<void> toggleMedicationTaken(String medicationId, bool isTaken) async {
    try {
      await _apiClient.patch(
        '${ApiConfig.medications}/$medicationId',
        body: {'isTaken': isTaken},
      );
    } catch (_) {}
  }

  @override
  Future<void> deleteMedication(String medicationId) async {
    try {
      await _apiClient.delete('${ApiConfig.medications}/$medicationId');
    } catch (_) {}
  }

  @override
  Future<RepositoryResult<NutritionSnapshotModel>> fetchNutrition() async {
    try {
      final json = await _apiClient.get(ApiConfig.nutrition);
      await _cache.writeJson(_nutritionCacheKey, json);
      return RepositoryResult(
        data: NutritionSnapshotModel.fromJson(json),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_nutritionCacheKey);
      if (cached != null) {
        return RepositoryResult(
          data: NutritionSnapshotModel.fromJson(cached.data),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }
      return RepositoryResult(
        data: AppSeedFixtures.nutritionSnapshot,
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<void> markMealEaten(String mealId) async {
    try {
      await _apiClient.patch(
        '${ApiConfig.nutrition}/meals/$mealId',
        body: {'isEaten': true},
      );
    } catch (_) {}
  }

  @override
  Future<void> updateWaterIntake(int cups) async {
    try {
      await _apiClient.patch(
        '${ApiConfig.nutrition}/water',
        body: {'waterIntake': cups},
      );
    } catch (_) {}
  }
}
