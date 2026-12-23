import '../../features/assistant_medications/presentation/bloc/nutrition_bloc.dart';

class NutritionFixture {
  static const int targetCalories = 1800;
  static const int waterTarget = 8;

  static List<Meal> get mockMeals => [
    Meal(
      id: '1',
      name: 'الإفطار',
      time: '8:00 ص',
      calories: 350,
      isEaten: true,
      items: ['شوفان بالحليب', 'موز', 'بيضة'],
    ),
    Meal(
      id: '2',
      name: 'الغداء',
      time: '1:00 م',
      calories: 550,
      isEaten: true,
      items: ['دجاج مشوي', 'أرز', 'خضار'],
    ),
    Meal(
      id: '3',
      name: 'الوجبة الخفيفة',
      time: '4:00 م',
      calories: 200,
      isEaten: false,
      items: ['زبيرة', 'تفاح'],
    ),
    Meal(
      id: '4',
      name: 'العشاء',
      time: '8:00 م',
      calories: 700,
      isEaten: false,
      items: ['سمك', 'سلطة', 'بطاطس'],
    ),
  ];

  static List<Nutrient> get mockNutrients => [
    Nutrient(name: 'بروتين', current: 45, target: 60, unit: 'g'),
    Nutrient(name: 'كربوهيدرات', current: 180, target: 250, unit: 'g'),
    Nutrient(name: 'دهون', current: 35, target: 50, unit: 'g'),
    Nutrient(name: 'ألياف', current: 12, target: 20, unit: 'g'),
  ];
}
