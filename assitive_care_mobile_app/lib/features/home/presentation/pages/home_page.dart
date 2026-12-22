import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/stress_status_card.dart';
import '../bloc/home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc()..add(const HomeLoadData()),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  StressLevel _stressLevel = StressLevel.high;
  bool _sosTriggered = false;

  final List<_ScheduleEntry> _schedule = [
    _ScheduleEntry(name: 'فيتامين د', time: '8:00 ص', taken: false),
    _ScheduleEntry(name: 'أوميجا 3', time: '1:00 م', taken: false),
    _ScheduleEntry(name: 'ميلاتونين', time: '8:30 م', taken: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.homeTitle,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is HomeLoaded) {
                  return _buildHomeContent(context, state);
                } else if (state is HomeError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: const TextStyle(color: AppColors.error),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRouter.assistantMedications);
        },
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 4,
        child: const Icon(Icons.smart_toy_outlined, size: 26),
      ),
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.home,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildHomeContent(BuildContext context, HomeLoaded state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StressStatusCard(
            level: _stressLevel,
            onChanged: (next) => setState(() => _stressLevel = next),
          ),
          const SizedBox(height: 16),
          _buildChildStatusCard(context, state),
          const SizedBox(height: 20),
          _buildVitalSignsSection(context),
          const SizedBox(height: 20),
          _buildScheduleCard(context),
          const SizedBox(height: 16),
          _buildAskAssistantCard(context),
          const SizedBox(height: 16),
          _buildLatestAlertsCard(context),
          const SizedBox(height: 16),
          _buildEmergencyProtocolCard(context),
        ],
      ),
    );
  }

  Widget _buildChildStatusCard(BuildContext context, HomeLoaded state) {
    return AppSurfaceCard(
      color: AppColors.sageSurface,
      borderColor: AppColors.sageBorder,
      borderRadius: 22,
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 16),
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              'أ',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '${state.userName} بخير ونشِط',
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.location_on_outlined,
                color: AppColors.textSecondary,
                size: 16,
              ),
              SizedBox(width: 4),
              Flexible(
                child: Text(
                  'مدرسة الرواد الابتدائية • داخل المنطقة الآمنة',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppSurfaceCard(
            borderRadius: 16,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            onTap: () {
              Navigator.pushNamed(context, AppRouter.monitoring);
            },
            child: const Row(
              children: [
                Icon(
                  Icons.watch_outlined,
                  color: AppColors.textPrimary,
                  size: 20,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'CareWatch v2 · 82%',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                AppStatusBadge(
                  label: 'متصلة',
                  backgroundColor: AppColors.mintSoft,
                  textColor: AppColors.mintText,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVitalSignsSection(BuildContext context) {
    final stressText = _stressLevel == StressLevel.calm
        ? 'منخفض'
        : (_stressLevel == StressLevel.elevated ? 'مرتفع' : 'عالٍ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Flexible(
              child: Text(
                'المؤشرات الحيوية',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.pushNamed(context, AppRouter.activityHealth);
              },
              borderRadius: BorderRadius.circular(8),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                child: Text(
                  'التفاصيل',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildVitalTile(
                context: context,
                icon: Icons.favorite_border_rounded,
                iconBg: AppColors.roseSoft,
                iconColor: AppColors.error,
                value: '78',
                label: 'النبض',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildVitalTile(
                context: context,
                icon: Icons.directions_walk_rounded,
                iconBg: AppColors.sageSurface,
                iconColor: AppColors.primary,
                value: '5,420',
                label: 'الخطوات',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _buildVitalTile(
                context: context,
                icon: Icons.psychology_outlined,
                iconBg: AppColors.infoSoft,
                iconColor: AppColors.secondary,
                value: stressText,
                label: 'التوتر',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildVitalTile({
    required BuildContext context,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      onTap: () {
        Navigator.pushNamed(context, AppRouter.monitoring);
      },
      child: Column(
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: iconBg,
            iconColor: iconColor,
            size: 38,
            iconSize: 20,
            borderRadius: 12,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard(BuildContext context) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Text(
                  'جدول اليوم',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              InkWell(
                // onTap: () {
                //   Navigator.pushNamed(context, AppRouter.medications);
                // },
                borderRadius: BorderRadius.circular(8),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                  child: Text(
                    'الكل',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (int i = 0; i < _schedule.length; i++) ...[
            _buildScheduleRow(_schedule[i]),
            if (i < _schedule.length - 1)
              const Divider(height: 1, color: AppColors.dividerLight),
          ],
        ],
      ),
    );
  }

  Widget _buildScheduleRow(_ScheduleEntry item) {
    return InkWell(
      onTap: () {
        setState(() {
          item.taken = !item.taken;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            const AppIconBadge(
              icon: Icons.medication_outlined,
              backgroundColor: AppColors.sageSurface,
              iconColor: AppColors.primary,
              size: 40,
              iconSize: 20,
              borderRadius: 12,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: item.taken
                          ? AppColors.textSecondary
                          : AppColors.textPrimary,
                      decoration:
                          item.taken ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.time,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              item.taken
                  ? Icons.check_circle_rounded
                  : Icons.check_circle_outline_rounded,
              color: item.taken ? AppColors.primary : AppColors.textPrimary,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAskAssistantCard(BuildContext context) {
    return AppSurfaceCard(
      color: AppColors.infoSoft,
      borderColor: const Color(0xFFD2E0EC),
      borderRadius: 18,
      padding: const EdgeInsets.all(14),
      onTap: () {
        Navigator.pushNamed(context, AppRouter.assistantMedications);
      },
      child: const Row(
        children: [
          AppIconBadge(
            icon: Icons.smart_toy_outlined,
            backgroundColor: AppColors.surface,
            iconColor: AppColors.secondary,
            size: 44,
            iconSize: 22,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'اسأل المساعد الذكي',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'إرشادات فورية حسب حالة أحمد وبيانات اليوم',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: AppColors.secondary,
          ),
        ],
      ),
    );
  }

  Widget _buildLatestAlertsCard(BuildContext context) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Flexible(
                child: Text(
                  'آخر التنبيهات',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              InkWell(
                onTap: () => Navigator.pushNamed(context, AppRouter.alerts),
                borderRadius: BorderRadius.circular(20),
                child: const AppStatusBadge(
                  label: '٣ جديد',
                  backgroundColor: AppColors.roseSoft,
                  textColor: AppColors.error,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildAlertPreviewRow(
            context: context,
            icon: Icons.volume_up_rounded,
            iconBg: AppColors.amberSoft,
            iconColor: AppColors.warning,
            title: 'توتر عالي — ضوضاء',
            time: 'منذ ٤ دقائق',
          ),
          const Divider(height: 18, color: AppColors.dividerLight),
          _buildAlertPreviewRow(
            context: context,
            icon: Icons.location_off_outlined,
            iconBg: AppColors.roseSoft,
            iconColor: AppColors.error,
            title: 'خروج من المنطقة الآمنة',
            time: 'منذ ٥ دقائق',
          ),
        ],
      ),
    );
  }

  Widget _buildAlertPreviewRow({
    required BuildContext context,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String time,
  }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, AppRouter.alerts),
      borderRadius: BorderRadius.circular(10),
      child: Row(
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: iconBg,
            iconColor: iconColor,
            size: 38,
            iconSize: 19,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.textHint,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyProtocolCard(BuildContext context) {
    return AppSurfaceCard(
      color: AppColors.roseCardBg,
      borderColor: AppColors.roseBorder,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const AppIconBadge(
            icon: Icons.emergency_outlined,
            backgroundColor: AppColors.roseSoft,
            iconColor: AppColors.error,
            size: 44,
            iconSize: 22,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'بروتوكول الطوارئ',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'إرسال تنبيه فوري لجهات الاتصال والمشرفين',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () {
              setState(() => _sosTriggered = !_sosTriggered);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    _sosTriggered
                        ? 'تم تفعيل نداء الطوارئ SOS وإخطار المشرفين'
                        : 'تم إلغاء نداء الطوارئ SOS',
                  ),
                  backgroundColor: _sosTriggered
                      ? AppColors.error
                      : AppColors.primary,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  _sosTriggered ? AppColors.primaryDark : AppColors.error,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              _sosTriggered ? 'نشط' : 'SOS',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleEntry {
  final String name;
  final String time;
  bool taken;

  _ScheduleEntry({
    required this.name,
    required this.time,
    required this.taken,
  });
}
