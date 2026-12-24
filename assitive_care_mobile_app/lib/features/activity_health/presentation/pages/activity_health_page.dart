import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/offline_stale_banner.dart';
import '../bloc/activity_health_bloc.dart';

class ActivityHealthPage extends StatelessWidget {
  const ActivityHealthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ActivityHealthBloc()..add(const ActivityHealthLoadData()),
      child: const ActivityHealthView(),
    );
  }
}

class ActivityHealthView extends StatefulWidget {
  const ActivityHealthView({super.key});

  @override
  State<ActivityHealthView> createState() => _ActivityHealthViewState();        
}

class _ActivityHealthViewState extends State<ActivityHealthView> {
  int _selectedPeriod = 0; // 0: يوم, 1: أسبوع, 2: شهر

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.activityHealthTitle,
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<ActivityHealthBloc, ActivityHealthState>(
              builder: (context, state) {
                if (state is ActivityHealthLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is ActivityHealthLoaded) {
                  return _buildActivityHealthContent(state);
                } else if (state is ActivityHealthError) {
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
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.home,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildActivityHealthContent(ActivityHealthLoaded state) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OfflineStaleBanner(
            isOffline: state.isOffline,
            isStale: state.isStale,
            lastUpdated: state.lastUpdated,
            onRetry: () => context
                .read<ActivityHealthBloc>()
                .add(const ActivityHealthLoadData()),
          ),
          _buildPeriodSelector(),
          const SizedBox(height: 16),
          _buildMetricsGrid(state),
          const SizedBox(height: 16),
          _buildHeartRateTrend(),
          const SizedBox(height: 16),
          _buildWeeklyActivity(),
          const SizedBox(height: 20),
          const Text(
            'رؤى النشاط',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          _buildInsightCard(
            icon: Icons.directions_walk_rounded,
            iconBg: AppColors.sageSurface,
            iconColor: AppColors.primary,
            title: 'نشاط منتظم خلال الصباح',
            description: 'حقق أحمد 88% من هدف الحركة اليومي في الفترة الصباحية.',
          ),
          const SizedBox(height: 10),
          _buildInsightCard(
            icon: Icons.favorite_border_rounded,
            iconBg: AppColors.infoSoft,
            iconColor: AppColors.secondary,
            title: 'استقرار متوسط النبض',
            description: 'متوسط النبض 78 ن/د ضمن المعدل الطبيعي الهادئ أثناء الحصص.',
          ),
          const SizedBox(height: 10),
          _buildInsightCard(
            icon: Icons.nights_stay_outlined,
            iconBg: AppColors.amberSoft,
            iconColor: AppColors.warning,
            title: 'توازن النشاط والراحة',
            description: 'أعلى حركة أسبوعية سُجلت يوم الخميس بمستوى نشاط ممتاز.',
          ),
          const SizedBox(height: 16),
          _buildFooterNote(),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    const labels = ['يوم', 'أسبوع', 'شهر'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.sageSurface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = _selectedPeriod == index;
          return Expanded(
            child: InkWell(
              onTap: () {
                setState(() => _selectedPeriod = index);
                const periodKeys = ['day', 'week', 'month'];
                context.read<ActivityHealthBloc>().add(
                      ActivityHealthLoadData(period: periodKeys[index]),
                    );
              },
              borderRadius: BorderRadius.circular(10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.surface : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isSelected
                      ? const [
                          BoxShadow(
                            color: AppColors.cardShadow,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  labels[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: isSelected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontWeight:
                        isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildMetricsGrid(ActivityHealthLoaded state) {
    final stepsValue = _selectedPeriod == 0
        ? '5,420'
        : (_selectedPeriod == 1 ? '36,800' : '148,200');
    final avgHr = _selectedPeriod == 0
        ? '78'
        : (_selectedPeriod == 1 ? '81' : '79');

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.55,
      children: [
        _buildMetricCard(
          label: 'متوسط النبض',
          value: avgHr,
          unit: 'ن/د',
        ),
        _buildMetricCard(
          label: 'الخطوات',
          value: stepsValue,
        ),
        _buildMetricCard(
          label: 'الأكسجين',
          value: '${state.oxygenLevel}%',
        ),
        _buildMetricCard(
          label: 'الحرارة',
          value: '${state.temperature}°',
        ),
      ],
    );
  }

  Widget _buildMetricCard({
    required String label,
    required String value,
    String? unit,
  }) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (unit != null)
                    TextSpan(
                      text: ' $unit',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeartRateTrend() {
    const times = ['8ص', '10ص', '12م', '2م', '4م', '6م'];
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'اتجاه ضربات القلب',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 120,
            width: double.infinity,
            child: CustomPaint(
              painter: _HeartRateAreaPainter(),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: times
                .map(
                  (t) => Text(
                    t,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: AppColors.textHint,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyActivity() {
    const days = ['سبت', 'أحد', 'اثنين', 'ثلاثاء', 'أربعاء', 'خميس', 'جمعة'];
    const values = [0.55, 0.65, 0.48, 0.78, 0.72, 0.88, 0.60];

    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'الحركة الأسبوعية',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(days.length, (index) {
                final isSelected = index == 4;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              heightFactor: values[index],
                              child: Container(
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primaryDark
                                      : AppColors.primaryLight,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          days[index],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                            color: isSelected
                                ? AppColors.textPrimary
                                : AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String description,
  }) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: iconBg,
            iconColor: iconColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterNote() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.sageSurface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sageBorder),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: AppColors.primary,
            size: 18,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'ملاحظة: يتم مزامنة بيانات النشاط والحرارة والأكسجين تلقائيًا كل 5 دقائق عند اتصال الساعة.',
              style: TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeartRateAreaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.dividerLight
      ..strokeWidth = 1;

    for (int i = 0; i <= 3; i++) {
      final y = (size.height / 3) * i;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final points = [
      Offset(0, size.height * 0.68),
      Offset(size.width * 0.14, size.height * 0.60),
      Offset(size.width * 0.28, size.height * 0.25),
      Offset(size.width * 0.38, size.height * 0.42),
      Offset(size.width * 0.50, size.height * 0.65),
      Offset(size.width * 0.64, size.height * 0.56),
      Offset(size.width * 0.78, size.height * 0.22),
      Offset(size.width * 0.88, size.height * 0.55),
      Offset(size.width, size.height * 0.68),
    ];

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withValues(alpha: 0.26),
          AppColors.primary.withValues(alpha: 0.02),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = AppColors.primaryDark
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
