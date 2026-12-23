import '../../features/aac_cards/data/models/aac_card_model.dart';
import '../../features/activity_health/data/models/activity_health_model.dart';
import '../../features/alerts/data/models/alert_model.dart';
import '../../features/analytics/data/models/analytics_model.dart';
import '../../features/assistant_medications/data/models/medication_model.dart';
import '../../features/assistant_medications/data/models/nutrition_models.dart';
import '../../features/calming_settings/data/models/calming_settings_model.dart';
import '../../features/home/data/models/home_summary_model.dart';
import '../../features/monitoring/data/models/vital_thresholds_model.dart';
import '../../features/reports/data/models/report_models.dart';
import '../device/device_data_source.dart';

/// Centralized development & demo fixtures.
/// Remove this file once all endpoints are backed by live API / BLE streams.
class AppSeedFixtures {
  const AppSeedFixtures._();

  static HomeSummaryModel homeSummary() => HomeSummaryModel(
        childId: 'child_ahmed_01',
        childName: 'أحمد',
        schoolName: 'مدرسة الرواد الابتدائية',
        insideSafeZone: true,
        watchName: 'CareWatch v2',
        watchBattery: 82,
        watchConnected: true,
        heartRate: 78,
        steps: 5420,
        todayDate: DateTime.now(),
      );

  static WatchVitalsPacket latestWatchVitals() => WatchVitalsPacket(
        heartRate: 96,
        hrvMs: 38,
        skinTempCelsius: 34.1,
        gsrMicroSiemens: 6.8,
        noiseDb: 78,
        batteryPercent: 82,
        timestamp: DateTime.now(),
      );

  static const VitalThresholdsModel defaultVitalThresholds =
      VitalThresholdsModel();

  static List<AlertModel> alerts() => [
        AlertModel(
          id: 'alert_001',
          title: 'توتر عالٍ — ضوضاء',
          message:
              'ضوضاء 78 dB مع ارتفاع التعرق العصبي GSR. السبب المتوقع: ضوضاء عالية.',
          time: 'منذ ٤ دقائق',
          type: 'warning',
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 4)),
        ),
        AlertModel(
          id: 'alert_002',
          title: 'خروج من المنطقة الآمنة',
          message: 'أحمد خرج من منطقة «المدرسة» الساعة 2:30 م.',
          time: 'منذ ٥ دقائق',
          type: 'critical',
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
        ),
        AlertModel(
          id: 'alert_003',
          title: 'ارتفاع معدل ضربات القلب',
          message: '115 نبضة/د أثناء الراحة لمدة 10 دقائق.',
          time: 'منذ ٢٥ دقيقة',
          type: 'warning',
          isRead: false,
          createdAt: DateTime.now().subtract(const Duration(minutes: 25)),
        ),
        AlertModel(
          id: 'alert_004',
          title: 'حركة متكررة ملحوظة',
          message: 'رصد مستشعر IMU نمط حركة متكررة قبل وقت الفسحة.',
          time: 'منذ ساعة',
          type: 'warning',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(hours: 1)),
        ),
        AlertModel(
          id: 'alert_005',
          title: 'انخفاض تقلب النبض HRV',
          message: 'وصل HRV إلى 38 ms مع إشارة مبكرة لانزعاج حسي.',
          time: 'منذ ساعتين',
          type: 'warning',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        ),
        AlertModel(
          id: 'alert_006',
          title: 'ضغط كارت تواصل «دوشة»',
          message: 'أحمد استخدم كارت التواصل «دوشة» من شاشة الساعة.',
          time: 'منذ ٣ ساعات',
          type: 'info',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        AlertModel(
          id: 'alert_007',
          title: 'العودة إلى المنطقة الآمنة',
          message: 'عاد أحمد داخل نطاق «المدرسة» بنجاح.',
          time: 'منذ ٤ ساعات',
          type: 'info',
          isRead: true,
          createdAt: DateTime.now().subtract(const Duration(hours: 4)),
        ),
      ];

  static List<MedicationModel> medications() => const [
        MedicationModel(
          id: 'med_001',
          name: 'فيتامين د',
          dosage: 'قرص واحد',
          time: '8:00 ص',
          isTaken: true,
        ),
        MedicationModel(
          id: 'med_002',
          name: 'أوميجا 3',
          dosage: 'كبسولة',
          time: '1:00 م',
          isTaken: true,
        ),
        MedicationModel(
          id: 'med_003',
          name: 'ميلاتونين',
          dosage: '1 مجم',
          time: '8:30 م',
          isTaken: false,
        ),
        MedicationModel(
          id: 'med_004',
          name: 'شراب الحديد',
          dosage: '5 مل',
          time: '9:00 م',
          isTaken: false,
        ),
      ];

  static const NutritionSnapshotModel nutritionSnapshot =
      NutritionSnapshotModel(
    dailyCalories: 900,
    targetCalories: 1800,
    meals: [
      MealModel(
        id: 'meal_001',
        name: 'الإفطار',
        time: '8:00 ص',
        calories: 350,
        isEaten: true,
        items: ['شوفان بالحليب', 'موز', 'بيضة'],
      ),
      MealModel(
        id: 'meal_002',
        name: 'الغداء',
        time: '1:00 م',
        calories: 550,
        isEaten: true,
        items: ['دجاج مشوي', 'أرز', 'خضار'],
      ),
      MealModel(
        id: 'meal_003',
        name: 'الوجبة الخفيفة',
        time: '4:00 م',
        calories: 200,
        isEaten: false,
        items: ['زبادي', 'تفاح'],
      ),
      MealModel(
        id: 'meal_004',
        name: 'العشاء',
        time: '8:00 م',
        calories: 700,
        isEaten: false,
        items: ['سمك', 'سلطة', 'بطاطس'],
      ),
    ],
    waterIntake: 4,
    waterTarget: 8,
    nutrients: [
      NutrientModel(name: 'بروتين', current: 45, target: 60, unit: 'g'),
      NutrientModel(name: 'كربوهيدرات', current: 180, target: 250, unit: 'g'),
      NutrientModel(name: 'دهون', current: 35, target: 50, unit: 'g'),
      NutrientModel(name: 'ألياف', current: 12, target: 20, unit: 'g'),
    ],
  );

  static const List<AacCategoryModel> aacCategories = [
    AacCategoryModel(id: 'cat_001', name: 'المشاعر', iconName: 'emotions'),
    AacCategoryModel(id: 'cat_002', name: 'الطعام', iconName: 'food'),
    AacCategoryModel(id: 'cat_003', name: 'النشاط', iconName: 'activity'),
    AacCategoryModel(id: 'cat_004', name: 'الصحة', iconName: 'health'),
  ];

  static const List<AacCardModel> aacCards = [
    AacCardModel(id: 'card_001', text: 'عايز أشرب', iconName: 'water', categoryId: 'cat_001'),
    AacCardModel(id: 'card_002', text: 'الحمام', iconName: 'bathroom', categoryId: 'cat_001'),
    AacCardModel(id: 'card_003', text: 'كفاية / وقف', iconName: 'stop', categoryId: 'cat_001'),
    AacCardModel(id: 'card_004', text: 'دوشة', iconName: 'noise', categoryId: 'cat_001'),
    AacCardModel(id: 'card_005', text: 'جعان', iconName: 'food', categoryId: 'cat_002'),
    AacCardModel(id: 'card_006', text: 'حضن', iconName: 'hug', categoryId: 'cat_001'),
    AacCardModel(id: 'card_007', text: 'عايز ألعب', iconName: 'play', categoryId: 'cat_003'),
    AacCardModel(id: 'card_008', text: 'بيوجعني', iconName: 'pain', categoryId: 'cat_004'),
    AacCardModel(id: 'card_009', text: 'تعبان', iconName: 'tired', categoryId: 'cat_004'),
    AacCardModel(id: 'card_010', text: 'لأ', iconName: 'no', categoryId: 'cat_001'),
    AacCardModel(id: 'card_011', text: 'أيوه', iconName: 'yes', categoryId: 'cat_001'),
    AacCardModel(id: 'card_012', text: 'عايز أروح', iconName: 'home', categoryId: 'cat_003'),
  ];

  static const List<String> aacDefaultSelectedIds = [
    'card_001',
    'card_002',
    'card_003',
    'card_004',
  ];

  static const CalmingSettingsModel calmingSettings = CalmingSettingsModel(
    enableSounds: false,
    enableVibrations: false,
    enableVisualAlerts: true,
    soundVolume: 0.4,
    vibrationIntensity: 0.5,
    autoCalmingMode: false,
  );

  static ActivityHealthModel activitySummary(String period) {
    final steps = period == 'day'
        ? 5420
        : (period == 'week' ? 36800 : 148200);
    final avgHr = period == 'day' ? 78 : (period == 'week' ? 81 : 79);

    return ActivityHealthModel(
      steps: steps,
      avgHeartRate: avgHr,
      calories: 320,
      distance: 3.2,
      activeMinutes: 45,
      sleepHours: 7.5,
      waterIntake: 6,
      temperature: 36.8,
      oxygenLevel: 98,
      weeklyMovement: const [0.55, 0.65, 0.48, 0.78, 0.72, 0.88, 0.60],
    );
  }

  static const AnalyticsModel analytics = AnalyticsModel(
    weeklySteps: [5000, 6500, 4200, 7800, 5600, 8900, 7200],
    weeklySleep: [7, 6.5, 8, 7.5, 6, 8.5, 7],
    healthScore: 85,
    activityScore: 78,
    sleepScore: 82,
    seizureCountToday: 3,
    weeklyTriggers: [
      TriggerBreakdownModel(label: 'الضوضاء العالية', ratio: 0.78, category: 'warning'),
      TriggerBreakdownModel(label: 'حركة متكررة', ratio: 0.54, category: 'secondary'),
      TriggerBreakdownModel(label: 'تغيير الروتين', ratio: 0.35, category: 'primary'),
      TriggerBreakdownModel(label: 'الإضاءة الساطعة', ratio: 0.22, category: 'error'),
    ],
  );

  static List<ReportModel> reports() => [
        ReportModel(
          id: 'rep_001',
          title: 'تقرير الصحة الشهري',
          date: DateTime(2026, 12, 7),
          type: 'health',
        ),
        ReportModel(
          id: 'rep_002',
          title: 'تقرير النشاط الأسبوعي',
          date: DateTime(2026, 12, 11),
          type: 'activity',
        ),
        ReportModel(
          id: 'rep_003',
          title: 'تقرير الأدوية',
          date: DateTime(2026, 12, 13),
          type: 'medication',
        ),
      ];

  static List<SeizureLogModel> seizureLogs() => [
        SeizureLogModel(
          id: 'seizure_001',
          dateObj: DateTime(2026, 12, 8),
          date: '2026-12-08',
          time: '10:40',
          level: 'توتر عالٍ',
          trigger: 'ضوضاء عالية',
          pulse: 112,
          noiseDb: 79,
          duration: '4 د',
        ),
        SeizureLogModel(
          id: 'seizure_002',
          dateObj: DateTime(2026, 12, 9),
          date: '2026-12-09',
          time: '11:15',
          level: 'مرتفع',
          trigger: 'حركة متكررة',
          pulse: 104,
          noiseDb: 66,
          duration: '3 د',
        ),
        SeizureLogModel(
          id: 'seizure_003',
          dateObj: DateTime(2026, 12, 10),
          date: '2026-12-10',
          time: '03:05',
          level: 'توتر عالٍ',
          trigger: 'ضوضاء عالية',
          pulse: 118,
          noiseDb: 81,
          duration: '5 د',
        ),
        SeizureLogModel(
          id: 'seizure_004',
          dateObj: DateTime(2026, 12, 11),
          date: '2026-12-11',
          time: '12:20',
          level: 'مرتفع',
          trigger: 'توتر',
          pulse: 101,
          noiseDb: 64,
          duration: '2 د',
        ),
        SeizureLogModel(
          id: 'seizure_005',
          dateObj: DateTime(2026, 12, 12),
          date: '2026-12-12',
          time: '09:50',
          level: 'توتر عالٍ',
          trigger: 'ضوضاء عالية',
          pulse: 115,
          noiseDb: 76,
          duration: '4 د',
        ),
        SeizureLogModel(
          id: 'seizure_006',
          dateObj: DateTime(2026, 12, 13),
          date: '2026-12-13',
          time: '02:10',
          level: 'مرتفع',
          trigger: 'حركة متكررة',
          pulse: 103,
          noiseDb: 62,
          duration: '3 د',
        ),
        SeizureLogModel(
          id: 'seizure_007',
          dateObj: DateTime(2026, 12, 13),
          date: '2026-12-13',
          time: '05:45',
          level: 'توتر عالٍ',
          trigger: 'ضوضاء عالية',
          pulse: 114,
          noiseDb: 74,
          duration: '4 د',
        ),
        SeizureLogModel(
          id: 'seizure_008',
          dateObj: DateTime(2026, 12, 14),
          date: '2026-12-14',
          time: '11:05',
          level: 'مرتفع',
          trigger: 'تغيير روتين',
          pulse: 99,
          noiseDb: 50,
          duration: '2 د',
        ),
      ];
}
