import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../bloc/alerts_bloc.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AlertsBloc()..add(const AlertsLoadData()),
      child: const AlertsView(),
    );
  }
}

class AlertsView extends StatefulWidget {
  const AlertsView({super.key});

  @override
  State<AlertsView> createState() => _AlertsViewState();
}

class _AlertsViewState extends State<AlertsView> {
  final Map<String, _AlertFeedback> _feedbackMap = {};

  static const _actualChildStates = [
    'هادئ',
    'متوتر',
    'نوبة غضب',
    'انزعاج حسي',
    'إنذار خاطئ',
  ];

  int get _savedCount =>
      _feedbackMap.values.where((f) => f.isSaved).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.alertsTitle,
            isAlertsScreen: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<AlertsBloc, AlertsState>(
              builder: (context, state) {
                if (state is AlertsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is AlertsLoaded) {
                  return Column(
                    children: [
                      _buildLearningBanner(),
                      Expanded(
                        child: state.alerts.isEmpty
                            ? _buildEmptyState()
                            : _buildAlertsList(context, state.alerts),
                      ),
                    ],
                  );
                } else if (state is AlertsError) {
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
        currentTab: AppNavTab.alerts,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildLearningBanner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.sageSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sageBorder),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.psychology_outlined,
              color: AppColors.primary,
              size: 22,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'قيّم التنبيهات عشان النموذج يتعلم · $_savedCount تقييم محفوظ',
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none_rounded,
            size: 56,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'لا توجد تنبيهات حالياً',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertsList(BuildContext context, List<Alert> alerts) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      itemCount: alerts.length,
      separatorBuilder: (_, _) => const SizedBox(height: 14),
      itemBuilder: (context, index) => _buildAlertCard(context, alerts[index]),
    );
  }

  Widget _buildAlertCard(BuildContext context, Alert alert) {
    final isCritical = alert.type == 'critical';
    final isWarning = alert.type == 'warning';
    final iconBg = isCritical
        ? AppColors.roseSoft
        : (isWarning ? AppColors.amberSoft : AppColors.infoSoft);
    final iconColor = isCritical
        ? AppColors.error
        : (isWarning ? AppColors.warning : AppColors.secondary);
    final severityLabel =
        isCritical ? 'حرج' : (isWarning ? 'تحذير' : 'معلومة');

    final feedback = _feedbackMap[alert.id] ?? const _AlertFeedback();

    return AppSurfaceCard(
      borderRadius: 18,
      borderColor: isCritical ? AppColors.roseBorder : null,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIconBadge(
                icon: _getAlertIcon(alert.type),
                backgroundColor: iconBg,
                iconColor: iconColor,
                size: 42,
                iconSize: 21,
                borderRadius: 12,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          alert.title,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        AppStatusBadge(
                          label: severityLabel,
                          backgroundColor: iconBg,
                          textColor: iconColor,
                          fontSize: 11,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                        ),
                        if (!alert.isRead)
                          const AppStatusBadge(
                            label: 'جديد',
                            backgroundColor: AppColors.sageSurface,
                            textColor: AppColors.primary,
                            fontSize: 11,
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      alert.message,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      alert.time,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textHint,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (feedback.isSaved)
            _buildSavedFeedbackBox(alert.id, feedback)
          else
            _buildFeedbackPromptBox(context, alert.id, feedback),
        ],
      ),
    );
  }

  Widget _buildFeedbackPromptBox(
    BuildContext context,
    String alertId,
    _AlertFeedback feedback,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEDF1F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'هل التنبيه دقيق؟',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _buildFeedbackButton(
                label: 'نعم',
                icon: Icons.thumb_up_outlined,
                isSelected: feedback.isAccurate == true,
                selectedColor: AppColors.primary,
                onTap: () {
                  setState(() {
                    _feedbackMap[alertId] = feedback.copyWith(
                      isAccurate: true,
                      isSaved: false,
                    );
                  });
                  context.read<AlertsBloc>().add(AlertsMarkAsRead(alertId));
                },
              ),
              const SizedBox(width: 8),
              _buildFeedbackButton(
                label: 'لا',
                icon: Icons.thumb_down_outlined,
                isSelected: feedback.isAccurate == false,
                selectedColor: AppColors.error,
                onTap: () {
                  setState(() {
                    _feedbackMap[alertId] = feedback.copyWith(
                      isAccurate: false,
                      isSaved: false,
                    );
                  });
                  context.read<AlertsBloc>().add(AlertsMarkAsRead(alertId));
                },
              ),
            ],
          ),
          if (feedback.isAccurate != null) ...[
            const SizedBox(height: 10),
            const Text(
              'الحالة الفعلية للطفل:',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _actualChildStates.map((childState) {
                final isPicked = feedback.actualState == childState;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _feedbackMap[alertId] = feedback.copyWith(
                        actualState: childState,
                        isSaved: true,
                      );
                    });
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: isPicked ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            isPicked ? AppColors.primary : AppColors.divider,
                      ),
                    ),
                    child: Text(
                      childState,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: isPicked ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSavedFeedbackBox(String alertId, _AlertFeedback feedback) {
    final accuracyText = feedback.isAccurate == true ? 'نعم (دقيق)' : 'لا (غير دقيق)';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.sageSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.sageBorder),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_rounded,
            color: AppColors.mintText,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'شكرًا لتقييمك',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.mintText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'التقييم: $accuracyText · الحالة: ${feedback.actualState ?? ''}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              setState(() {
                _feedbackMap[alertId] = feedback.copyWith(isSaved: false);
              });
            },
            borderRadius: BorderRadius.circular(8),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Text(
                'تعديل',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackButton({
    required String label,
    required IconData icon,
    required bool isSelected,
    required Color selectedColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? selectedColor : AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? selectedColor : AppColors.divider,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 15,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getAlertIcon(String type) {
    switch (type) {
      case 'critical':
        return Icons.location_off_outlined;
      case 'warning':
        return Icons.volume_up_rounded;
      default:
        return Icons.monitor_heart_outlined;
    }
  }
}

class _AlertFeedback {
  final bool? isAccurate;
  final String? actualState;
  final bool isSaved;

  const _AlertFeedback({
    this.isAccurate,
    this.actualState,
    this.isSaved = false,
  });

  _AlertFeedback copyWith({
    bool? isAccurate,
    String? actualState,
    bool? isSaved,
  }) {
    return _AlertFeedback(
      isAccurate: isAccurate ?? this.isAccurate,
      actualState: actualState ?? this.actualState,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
