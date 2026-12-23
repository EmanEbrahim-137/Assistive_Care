import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';

class MorePage extends StatelessWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryFeatures = [
      const _MenuDestination(
        title: 'النشاط والصحة',
        subtitle: 'الخطوات واتجاه النبض والحركة الأسبوعية',
        icon: Icons.directions_walk_rounded,
        tint: AppColors.sageSurface,
        iconColor: AppColors.primary,
        route: AppRouter.activityHealth,
      ),
      const _MenuDestination(
        title: 'المساعد والأدوية',
        subtitle: 'المساعد الذكي وجدول الأدوية اليومي',
        icon: Icons.smart_toy_outlined,
        tint: AppColors.infoSoft,
        iconColor: AppColors.secondary,
        route: AppRouter.assistantMedications,
      ),
      const _MenuDestination(
        title: 'التحليلات',
        subtitle: 'النوبات مقابل الضوضاء والحركة والمحفزات',
        icon: Icons.insights_rounded,
        tint: AppColors.infoSoft,
        iconColor: AppColors.secondary,
        route: AppRouter.analytics,
      ),
      const _MenuDestination(
        title: 'كروت التواصل AAC',
        subtitle: 'مكتبة الكروت ومعاينة شاشة الساعة OLED',
        icon: Icons.grid_view_rounded,
        tint: AppColors.sageSurface,
        iconColor: AppColors.primary,
        route: AppRouter.aacCards,
      ),
      const _MenuDestination(
        title: 'التقارير',
        subtitle: 'تصدير PDF و CSV وسجل النوبات المفصل',
        icon: Icons.description_outlined,
        tint: AppColors.amberSoft,
        iconColor: AppColors.warning,
        route: AppRouter.reports,
      ),
      const _MenuDestination(
        title: 'إعدادات التهدئة',
        subtitle: 'الاهتزاز والصوت والتسجيل الصوتي المهدئ',
        icon: Icons.waves_rounded,
        tint: AppColors.infoSoft,
        iconColor: AppColors.secondary,
        route: AppRouter.calmingSettings,
      ),
      const _MenuDestination(
        title: "جهات الطوارئ",
        subtitle: "الارقام اللي هتتبلغ في حالة الطوارئ",
        icon: Icons.contact_phone_outlined,
        tint: AppColors.amberSoft,
        iconColor: AppColors.warning,
        route: AppRouter.emergencyContacts,
      ),
      const _MenuDestination(
        title: "الساعة الذكية", 
        subtitle: "الحالة والبطارية واعدادات الحساسات", 
        icon: Icons.watch_outlined, 
        tint: AppColors.sageSurface, 
        iconColor: AppColors.primary, 
        route: AppRouter.smartWatch),
      const _MenuDestination(
        title: "ملف الطفل", 
        subtitle: "بيانات أحمد والحساسية والاحتياجات الحسية", 
        icon: Icons.child_care_outlined, 
        tint: AppColors.sageSurface, 
        iconColor: AppColors.primary, 
        route: AppRouter.childProfile),
      const _MenuDestination(
        title: "المكتبة", 
        subtitle: " كتب وأدلة متخصصة للأهل والمعلمين   ", 
        icon: Icons.menu_book_outlined, 
        tint: AppColors.sageSurface, 
        iconColor: AppColors.primary, 
        route: AppRouter.library),
      const _MenuDestination(
        title: "الملف والاعدادات", 
        subtitle: "بيانات مقدم الرعاية وإعدادات الحساب", 
        icon: Icons.settings_outlined, 
        tint: AppColors.sageSurface, 
        iconColor: AppColors.primary, 
        route: AppRouter.profileSettings),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(title: 'المزيد'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSosCard(context),
                  const SizedBox(height: 14),
                  _buildDeviceSummaryCard(context),
                  const SizedBox(height: 18),
                  const Text(
                    'الأدوات والشاشات',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...primaryFeatures.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildDestinationTile(context, item),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.more,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildSosCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRouter.sos);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Color(0xFFFDECEC),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Color(0xFFF5C6C6)),
        ),
        child: Row(
          children: [
            Icon(Icons.sos_rounded,color:Color(0xFFD64545),size: 26,),
            SizedBox(width: 12,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Sos استعاثة", style: TextStyle(fontSize: 15,fontWeight: FontWeight.w700,color: Color(0xFFB33A3A))),
                SizedBox(height: 2,),
                Text('ارسال اشارة فورية لكل جهات الطوارئ',style: TextStyle(fontSize: 12.5,color:Color(0xFFB33A3A)),)
              ],
            ))
          ],
        ),
      ),
    );
  }

  Widget _buildDeviceSummaryCard(BuildContext context) {
    return AppSurfaceCard(
      color: AppColors.sageSurface,
      borderColor: AppColors.sageBorder,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      onTap: () => Navigator.pushNamed(context, AppRouter.monitoring),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'أ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أحمد • CareWatch v2',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'البطارية 82% • مدرسة الرواد الابتدائية',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const AppStatusBadge(
            label: 'متصلة',
            backgroundColor: AppColors.mintSoft,
            textColor: AppColors.mintText,
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationTile(BuildContext context, _MenuDestination item) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      onTap: () => Navigator.pushNamed(context, item.route),
      child: Row(
        children: [
          AppIconBadge(
            icon: item.icon,
            backgroundColor: item.tint,
            iconColor: item.iconColor,
            size: 44,
            iconSize: 21,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.subtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textHint,
            size: 22,
          ),
        ],
      ),
    );
  }
}

class _MenuDestination {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;
  final Color iconColor;
  final String route;

  const _MenuDestination({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
    required this.iconColor,
    required this.route,
  });
}
