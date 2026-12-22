import '../../../../core/device/device_data_source.dart';
import '../../../../core/fixtures/app_seed_fixtures.dart';
import '../../../../core/models/repository_result.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_config.dart';
import '../../../../core/storage/local_cache_service.dart';
import '../models/aac_card_model.dart';

class AacCardsBundle {
  final List<AacCategoryModel> categories;
  final List<AacCardModel> cards;
  final List<String> selectedIds;

  const AacCardsBundle({
    required this.categories,
    required this.cards,
    required this.selectedIds,
  });
}

abstract class AacCardsRepository {
  Future<RepositoryResult<AacCardsBundle>> fetchCards();
  Future<AacCardModel> addCard(AacCardModel card);
  Future<void> deleteCard(String cardId);
  Future<void> syncSelectedCards(List<String> cardIds);
}

class AacCardsRepositoryImpl implements AacCardsRepository {
  static const _cacheKey = 'aac_cards_cache';
  static const _cacheTtl = Duration(hours: 1);

  final ApiClient _apiClient;
  final LocalCacheService _cache;
  final DeviceDataSource _deviceDataSource;

  AacCardsRepositoryImpl({
    ApiClient? apiClient,
    LocalCacheService? cache,
    DeviceDataSource? deviceDataSource,
  })  : _apiClient = apiClient ?? ApiClient(),
        _cache = cache ?? SharedPrefsLocalCacheService(),
        _deviceDataSource = deviceDataSource ?? SimulatedCareWatchDataSource();

  @override
  Future<RepositoryResult<AacCardsBundle>> fetchCards() async {
    try {
      final json = await _apiClient.get(ApiConfig.aacCards);
      await _cache.writeJson(_cacheKey, json);
      final cards = (json['cards'] as List<dynamic>? ?? const [])
          .map(
            (e) => AacCardModel.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
      final selected = List<String>.from(json['selectedIds'] as List? ?? const []);
      return RepositoryResult(
        data: AacCardsBundle(
          categories: AppSeedFixtures.aacCategories,
          cards: cards,
          selectedIds: selected,
        ),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    } catch (_) {
      final cached = await _cache.readJson(_cacheKey);
      if (cached != null) {
        final cards = (cached.data['cards'] as List<dynamic>? ?? const [])
            .map(
              (e) => AacCardModel.fromJson(Map<String, dynamic>.from(e as Map)),
            )
            .toList();
        return RepositoryResult(
          data: AacCardsBundle(
            categories: AppSeedFixtures.aacCategories,
            cards: cards,
            selectedIds: List<String>.from(
              cached.data['selectedIds'] as List? ?? const [],
            ),
          ),
          isOffline: true,
          isStale: cached.isStale(_cacheTtl),
          lastUpdated: cached.cachedAt,
        );
      }

      return RepositoryResult(
        data: const AacCardsBundle(
          categories: AppSeedFixtures.aacCategories,
          cards: AppSeedFixtures.aacCards,
          selectedIds: AppSeedFixtures.aacDefaultSelectedIds,
        ),
        isOffline: false,
        isStale: false,
        lastUpdated: DateTime.now(),
      );
    }
  }

  @override
  Future<AacCardModel> addCard(AacCardModel card) async {
    try {
      final json = await _apiClient.post(ApiConfig.aacCards, body: card.toJson());
      return AacCardModel.fromJson(json);
    } catch (_) {
      return card;
    }
  }

  @override
  Future<void> deleteCard(String cardId) async {
    try {
      await _apiClient.delete('${ApiConfig.aacCards}/$cardId');
    } catch (_) {}
  }

  @override
  Future<void> syncSelectedCards(List<String> cardIds) async {
    await _deviceDataSource.syncAacCardIds(cardIds);
    try {
      await _apiClient.post(ApiConfig.aacSync, body: {'cardIds': cardIds});
    } catch (_) {}
  }
}
