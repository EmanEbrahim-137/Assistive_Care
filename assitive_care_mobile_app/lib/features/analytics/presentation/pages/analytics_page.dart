import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/app_router.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../bloc/analytics_bloc.dart';

class AnalyticsPage extends StatelessWidget {
  const AnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AnalyticsBloc()..add(const AnalyticsLoadData()),
      child: const AnalyticsView(),
    );
  }
}

class AnalyticsView extends StatelessWidget {
  const AnalyticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.analyticsTitle,
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<AnalyticsBloc, AnalyticsState>(
              builder: (context, state) {
                if (state is AnalyticsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is AnalyticsLoaded) {
                  return _buildAnalyticsContent(context);
                } else if (state is AnalyticsError) {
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

  Widget _buildAnalyticsContent(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSeizureChartCard(),
          const SizedBox(height: 14),
          _buildInsightCard(
            icon: Icons.volume_up_rounded,
            iconBg: AppColors.amberSoft,
            iconColor: AppColors.warning,
            title: 'الضوضاء العالية',
            description: 'سبقت 3 من 3 نوبات اليوم (أكثر من 70 dB)',
          ),
          const SizedBox(height: 12),
          _buildInsightCard(
            icon: Icons.open_with_rounded,
            iconBg: AppColors.infoSoft,
            iconColor: AppColors.secondary,
            title: 'حركة متكررة',
            description: 'ارتفاع الحركة IMU بيبدأ قبل النوبة بحوالي دقيقتين',
          ),
          const SizedBox(height: 12),
          _buildInsightCard(
            icon: Icons.access_time_rounded,
            iconBg: AppColors.sageSurface,
            iconColor: AppColors.primary,
            title: 'التوقيت المتكرر',
            description: '11 ص – 12 م و 3 م: وقت الفسحة والخروج من المدرسة',
          ),
          const SizedBox(height: 18),
          const Text(
            'المحفزات هذا الأسبوع',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          _buildWeeklyTriggersCard(),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamed(context, AppRouter.reports);
              },
              icon: const Icon(Icons.description_outlined, size: 19),
              label: const Text('استخراج تقرير'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeizureChartCard() {
    const hours = [
      '8',
      '9',
      '10',
      '11',
      '12',
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
    ];

    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'النوبات مقابل الضوضاء والحركة',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'اليوم • 3 نوبات',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),
          Stack(
            children: [
              SizedBox(
                height: 140,
                width: double.infinity,
                child: CustomPaint(painter: _SeizureCorrelationChartPainter()),
              ),
              const PositionedDirectional(
                top: 34,
                start: 4,
                child: Text(
                  '70 dB',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.warning,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: hours
                  .map(
                    (h) => Text(
                      h,
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: AppColors.textHint,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _buildLegendItem(
                swatch: Container(
                  width: 14,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.roseSoft,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                label: 'نوبة توتر',
              ),
              _buildLegendItem(
                swatch: Container(
                  width: 16,
                  height: 2.5,
                  color: AppColors.secondary,
                ),
                label: 'الضوضاء dB',
              ),
              _buildLegendItem(
                swatch: Container(
                  width: 16,
                  height: 2.5,
                  color: AppColors.primary,
                ),
                label: 'الحركة IMU',
              ),
              _buildLegendItem(
                swatch: Container(
                  width: 16,
                  height: 2,
                  color: AppColors.warning,
                ),
                label: 'حد 70 dB',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem({required Widget swatch, required String label}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        swatch,
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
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
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIconBadge(
            icon: icon,
            backgroundColor: iconBg,
            iconColor: iconColor,
            size: 42,
            iconSize: 21,
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklyTriggersCard() {
    const triggers = [
      ('الضوضاء العالية', 0.78, AppColors.warning),
      ('حركة متكررة', 0.54, AppColors.secondary),
      ('تغيير الروتين', 0.35, AppColors.primary),
      ('الإضاءة الساطعة', 0.22, AppColors.error),
    ];

    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
      child: Column(
        children: triggers.map((item) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.$1,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '${(item.$2 * 100).round()}%',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: item.$2,
                    minHeight: 7,
                    backgroundColor: AppColors.surfaceMuted,
                    valueColor: AlwaysStoppedAnimation<Color>(item.$3),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SeizureCorrelationChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final bandPaint = Paint()
      ..color = AppColors.roseSoft.withValues(alpha: 0.7);
    final bandWidth = size.width / 11;
    final bandIndices = [2.6, 3.65, 6.65];
    for (final idx in bandIndices) {
      final left = idx * bandWidth;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, 6, bandWidth * 0.92, size.height - 10),
          const Radius.circular(6),
        ),
        bandPaint,
      );
    }

    final thresholdY = size.height * 0.36;
    final thresholdPaint = Paint()
      ..color = AppColors.warning.withValues(alpha: 0.65)
      ..strokeWidth = 1.2;
    _drawDashedLine(
      canvas,
      Offset(0, thresholdY),
      Offset(size.width, thresholdY),
      thresholdPaint,
      dash: 4,
      gap: 4,
    );

    const noiseNormalized = [
      0.34,
      0.42,
      0.52,
      0.80,
      0.76,
      0.45,
      0.38,
      0.68,
      0.48,
      0.38,
      0.36,
      0.34,
    ];
    final noisePath = Path();
    for (int i = 0; i < noiseNormalized.length; i++) {
      final x = (size.width / (noiseNormalized.length - 1)) * i;
      final y = size.height - (noiseNormalized[i] * (size.height - 14)) - 6;
      if (i == 0) {
        noisePath.moveTo(x, y);
      } else {
        noisePath.lineTo(x, y);
      }
    }
    canvas.drawPath(
      noisePath,
      Paint()
        ..color = AppColors.secondary
        ..strokeWidth = 1.8
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    const imuNormalized = [
      0.16,
      0.28,
      0.38,
      0.82,
      0.66,
      0.22,
      0.14,
      0.56,
      0.28,
      0.20,
      0.16,
      0.10,
    ];
    final imuPath = Path();
    for (int i = 0; i < imuNormalized.length; i++) {
      final x = (size.width / (imuNormalized.length - 1)) * i;
      final y = size.height - (imuNormalized[i] * (size.height - 14)) - 6;
      if (i == 0) {
        imuPath.moveTo(x, y);
      } else {
        imuPath.lineTo(x, y);
      }
    }
    final imuPaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke;

    for (final ui.PathMetric metric in imuPath.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        final next = (dist + 4).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, next), imuPaint);
        dist += 7;
      }
    }
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint, {
    double dash = 4,
    double gap = 4,
  }) {
    double x = start.dx;
    while (x < end.dx) {
      final nextX = (x + dash).clamp(0.0, end.dx);
      canvas.drawLine(Offset(x, start.dy), Offset(nextX, end.dy), paint);
      x += dash + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
