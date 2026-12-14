import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/stress_status_card.dart';
import '../bloc/monitoring_bloc.dart';

class MonitoringPage extends StatelessWidget {
  const MonitoringPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MonitoringBloc()..add(const MonitoringLoadData()),
      child: const MonitoringView(),
    );
  }
}

class MonitoringView extends StatefulWidget {
  const MonitoringView({super.key});

  @override
  State<MonitoringView> createState() => _MonitoringViewState();
}

class _MonitoringViewState extends State<MonitoringView> {
  StressLevel _stressLevel = StressLevel.high;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.monitoringTitle,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<MonitoringBloc, MonitoringState>(
              builder: (context, state) {
                if (state is MonitoringLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is MonitoringLoaded) {
                  return _buildMonitoringContent();
                } else if (state is MonitoringError) {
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
        currentTab: AppNavTab.monitoring,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildMonitoringContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StressStatusCard(
            level: _stressLevel,
            onChanged: (next) => setState(() => _stressLevel = next),
          ),
          const SizedBox(height: 16),
          _buildVitalsGrid(),
          const SizedBox(height: 16),
          _buildFooterNote(),
        ],
      ),
    );
  }

  Widget _buildVitalsGrid() {
    final isHigh = _stressLevel == StressLevel.high;
    final isCalm = _stressLevel == StressLevel.calm;

    final metrics = [
      _GaugeMetric(
        code: 'HR',
        status: 'طبيعي',
        isAlert: false,
        value: isCalm ? '76' : (isHigh ? '96' : '88'),
        progress: isCalm ? 0.50 : (isHigh ? 0.64 : 0.58),
        label: 'النبض',
        unit: 'ن/د',
      ),
      _GaugeMetric(
        code: 'HRV',
        status: isCalm ? 'طبيعي' : 'خارج المعدل',
        isAlert: !isCalm,
        value: isCalm ? '58' : (isHigh ? '38' : '44'),
        progress: isCalm ? 0.62 : (isHigh ? 0.34 : 0.44),
        label: 'تقلب النبض',
        unit: 'ms',
      ),
      const _GaugeMetric(
        code: 'Skin Temp',
        status: 'طبيعي',
        isAlert: false,
        value: '34.1',
        progress: 0.55,
        label: 'حرارة الجلد',
        unit: 'C°',
      ),
      _GaugeMetric(
        code: 'GSR',
        status: isCalm ? 'طبيعي' : 'خارج المعدل',
        isAlert: !isCalm,
        value: isCalm ? '2.4' : (isHigh ? '6.8' : '4.8'),
        progress: isCalm ? 0.35 : (isHigh ? 0.58 : 0.48),
        label: 'التعرق العصبي',
        unit: 'µS',
      ),
      _GaugeMetric(
        code: 'Noise',
        status: isCalm ? 'طبيعي' : 'خارج المعدل',
        isAlert: !isCalm,
        value: isCalm ? '52' : (isHigh ? '78' : '68'),
        progress: isCalm ? 0.45 : (isHigh ? 0.76 : 0.64),
        label: 'الضوضاء',
        unit: 'dB',
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.96,
      ),
      itemCount: metrics.length,
      itemBuilder: (context, index) => _buildGaugeCard(metrics[index]),
    );
  }

  Widget _buildGaugeCard(_GaugeMetric metric) {
    final arcColor =
        metric.isAlert ? AppColors.warning : AppColors.secondary;
    final badgeBg =
        metric.isAlert ? AppColors.amberSoft : AppColors.infoSoft;

    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  metric.code,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              AppStatusBadge(
                label: metric.status,
                backgroundColor: badgeBg,
                textColor: arcColor,
                fontSize: 10.5,
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              ),
            ],
          ),
          SizedBox(
            height: 76,
            width: 116,
            child: CustomPaint(
              painter: _SemiCircleGaugePainter(
                progress: metric.progress,
                activeColor: arcColor,
                trackColor: AppColors.gaugeTrack,
              ),
              child: Align(
                alignment: const Alignment(0, 0.55),
                child: Text(
                  metric.value,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${metric.label} ',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                TextSpan(
                  text: metric.unit,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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
              'ملاحظة: يتم تحديث القراءات لحظيًا من ساعة CareWatch v2 وتُستخدم لمراقبة علامات التوتر المبكرة وليست بديلًا عن التقييم الطبي.',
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

class _GaugeMetric {
  final String code;
  final String status;
  final bool isAlert;
  final String value;
  final double progress;
  final String label;
  final String unit;

  const _GaugeMetric({
    required this.code,
    required this.status,
    required this.isAlert,
    required this.value,
    required this.progress,
    required this.label,
    required this.unit,
  });
}

class _SemiCircleGaugePainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color trackColor;

  const _SemiCircleGaugePainter({
    required this.progress,
    required this.activeColor,
    required this.trackColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 9.0;
    final center = Offset(size.width / 2, size.height - 6);
    final radius = math.min(size.width / 2 - strokeWidth, size.height - 12);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final activePaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(rect, math.pi, math.pi, false, trackPaint);
    canvas.drawArc(
      rect,
      math.pi,
      math.pi * progress.clamp(0.0, 1.0),
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SemiCircleGaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor;
  }
}
