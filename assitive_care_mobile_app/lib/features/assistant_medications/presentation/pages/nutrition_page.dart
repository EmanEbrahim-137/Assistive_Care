// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../bloc/nutrition_bloc.dart';

// class NutritionPage extends StatelessWidget {
//   const NutritionPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => NutritionBloc()..add(const NutritionLoadData()),
//       child: const NutritionView(),
//     );
//   }
// }

// class NutritionView extends StatelessWidget {
//   const NutritionView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(
//         backgroundColor: AppColors.surface,
//         elevation: 0,
//         title: const Text(
//           'التغذية',
//           style: TextStyle(color: AppColors.textPrimary),
//         ),
//       ),
//       body: BlocBuilder<NutritionBloc, NutritionState>(
//         builder: (context, state) {
//           if (state is NutritionLoading) {
//             return const Center(child: CircularProgressIndicator());
//           } else if (state is NutritionLoaded) {
//             return _buildNutritionContent(context, state);
//           } else if (state is NutritionError) {
//             return Center(
//               child: Text(
//                 state.message,
//                 style: const TextStyle(color: AppColors.error),
//               ),
//             );
//           }
//           return const SizedBox.shrink();
//         },
//       ),
//       bottomNavigationBar: _buildBottomNavigationBar(context),
//     );
//   }

//   Widget _buildNutritionContent(BuildContext context, NutritionLoaded state) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           _buildCaloriesCard(state),
//           const SizedBox(height: 16),
//           _buildWaterCard(context, state),
//           const SizedBox(height: 16),
//           _buildNutrientsSection(state),
//           const SizedBox(height: 16),
//           _buildMealsSection(context, state),
//           const SizedBox(height: 16),
//           _buildTipsSection(),
//           const SizedBox(height: 80),
//         ],
//       ),
//     );
//   }

//   Widget _buildCaloriesCard(NutritionLoaded state) {
//     final progress = state.caloriesProgress;

//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   'السعرات الحرارية اليومية',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     '${state.dailyCalories} / ${state.targetCalories} kcal',
//                     style: const TextStyle(
//                       color: AppColors.primary,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             LinearProgressIndicator(
//               value: progress,
//               backgroundColor: AppColors.divider,
//               valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               '${(progress * 100).toInt()}% من الهدف اليومي',
//               style: const TextStyle(
//                 fontSize: 14,
//                 color: AppColors.textSecondary,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildWaterCard(BuildContext context, NutritionLoaded state) {
//     final progress = state.waterProgress;

//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               color: AppColors.secondary.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Icon(Icons.water_drop, color: AppColors.secondary, size: 32),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'استهلاك الماء',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Row(
//                   children: [
//                     Text(
//                       '${state.waterIntake} / ${state.waterTarget} أكواب',
//                       style: const TextStyle(
//                         fontSize: 14,
//                         color: AppColors.textSecondary,
//                       ),
//                     ),
//                     const Spacer(),
//                     IconButton(
//                       icon: const Icon(Icons.add_circle, color: AppColors.secondary),
//                       onPressed: () {
//                         // TODO: Add water
//                       },
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 8),
//                 LinearProgressIndicator(
//                   value: progress,
//                   backgroundColor: AppColors.divider,
//                   valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildNutrientsSection(NutritionLoaded state) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'العناصر الغذائية',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 16),
//             ...state.nutrients.map((nutrient) => _buildNutrientRow(nutrient)),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildNutrientRow(Nutrient nutrient) {
//     final progress = nutrient.current / nutrient.target;
//     final isComplete = progress >= 1.0;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 nutrient.name,
//                 style: const TextStyle(
//                   fontSize: 14,
//                   color: AppColors.textPrimary,
//                 ),
//               ),
//               Text(
//                 '${nutrient.current}${nutrient.unit} / ${nutrient.target}${nutrient.unit}',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: isComplete ? AppColors.success : AppColors.textSecondary,
//                   fontWeight: isComplete ? FontWeight.bold : FontWeight.normal,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           LinearProgressIndicator(
//             value: progress.clamp(0.0, 1.0),
//             backgroundColor: AppColors.divider,
//             valueColor: AlwaysStoppedAnimation<Color>(
//               isComplete ? AppColors.success : AppColors.primary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMealsSection(BuildContext context, NutritionLoaded state) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'وجبات اليوم',
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 12),
//         ...state.meals.map((meal) => _buildMealCard(context, meal)),
//       ],
//     );
//   }

//   Widget _buildMealCard(BuildContext context, Meal meal) {
//     return Card(
//       elevation: 2,
//       margin: const EdgeInsets.only(bottom: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: meal.isEaten ? AppColors.success.withOpacity(0.1) : AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     meal.isEaten ? Icons.check_circle : Icons.restaurant,
//                     color: meal.isEaten ? AppColors.success : AppColors.primary,
//                     size: 20,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         meal.name,
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                           color: meal.isEaten ? AppColors.textSecondary : AppColors.textPrimary,
//                           decoration: meal.isEaten ? TextDecoration.lineThrough : null,
//                         ),
//                       ),
//                       Text(
//                         '${meal.time} • ${meal.calories} kcal',
//                         style: const TextStyle(
//                           fontSize: 12,
//                           color: AppColors.textSecondary,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 if (!meal.isEaten)
//                   ElevatedButton(
//                     onPressed: () {
//                       context.read<NutritionBloc>().add(NutritionMarkMealEaten(meal.id));
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: AppColors.primary,
//                       foregroundColor: Colors.white,
//                       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     ),
//                     child: const Text('تم'),
//                   ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: meal.items.map((item) {
//                 return Chip(
//                   label: Text(item),
//                   backgroundColor: AppColors.background,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                     side: const BorderSide(color: AppColors.divider),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTipsSection() {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 const Icon(Icons.lightbulb, color: AppColors.warning),
//                 const SizedBox(width: 12),
//                 const Text(
//                   'نصائح غذائية',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textPrimary,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             _buildTip('تأكد من شرب الماء بانتظام طوال اليوم'),
//             const SizedBox(height: 8),
//             _buildTip('تناول الفواكه والخضار مع كل وجبة'),
//             const SizedBox(height: 8),
//             _buildTip('تجنب الوجبات الثقيلة قبل النوم'),
//             const SizedBox(height: 8),
//             _buildTip('استخدم زيت الزيتون بدلاً من الدهون المشبعة'),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildTip(String tip) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text('• ', style: TextStyle(color: AppColors.primary, fontSize: 18)),
//         Expanded(
//           child: Text(
//             tip,
//             style: const TextStyle(
//               fontSize: 14,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildBottomNavigationBar(BuildContext context) {
//     return BottomNavigationBar(
//       currentIndex: 3,
//       onTap: (index) {
//         switch (index) {
//           case 0:
//             Navigator.pop(context);
//             break;
//           case 1:
//             Navigator.pushNamed(context, '/monitoring');
//             break;
//           case 2:
//             Navigator.pushNamed(context, '/alerts');
//             break;
//           case 3:
//             // Already on nutrition
//             break;
//           case 4:
//             // TODO: More page
//             break;
//         }
//       },
//       items: const [
//         BottomNavigationBarItem(
//           icon: Icon(Icons.home),
//           label: 'الرئيسية',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.favorite),
//           label: 'المتابعة',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.notifications),
//           label: 'التنبيهات',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.restaurant),
//           label: 'التغذية',
//         ),
//         BottomNavigationBarItem(
//           icon: Icon(Icons.more_horiz),
//           label: 'المزيد',
//         ),
//       ],
//     );
//   }
// }
