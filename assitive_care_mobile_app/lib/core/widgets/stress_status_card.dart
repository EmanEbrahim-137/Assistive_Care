import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../utils/app_router.dart';
import 'app_surface_card.dart';

enum StressLevel { calm, elevated, high }

class StressStatusCard extends StatelessWidget {
  final StressLevel level;
  final ValueChanged<StressLevel> onChanged;

  const StressStatusCard({
    super.key,
    required this.level,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isHigh = level == StressLevel.high;
    final isElevated = level == StressLevel.elevated;

    final cardBg = isHigh
        ? AppColors.roseCardBg
        : (isElevated ? const Color(0xFFFDF9F0) : AppColors.sageSurface);
    final cardBorder = isHigh
        ? AppColors.roseBorder
        : (isElevated ? const Color(0xFFEDE0C4) : AppColors.sageBorder);
    final iconBg = isHigh
        ? AppColors.roseSoft
        : (isElevated ? AppColors.amberSoft : AppColors.mintSoft);
    final iconColor = isHigh
        ? AppColors.error
        : (isElevated ? AppColors.warning : AppColors.mintText);
    final statusIcon = isHigh
        ? Icons.sentiment_dissatisfied_rounded
        : (isElevated
            ? Icons.sentiment_neutral_rounded
            : Icons.sentiment_satisfied_alt_rounded);
    final statusTitle = isHigh
        ? 'توتر عالي'
        : (isElevated ? 'توتر مرتفع' : 'هادئ ومستقر');
    final reasonText = isHigh
        ? 'السبب: ضوضاء عالية'
        : (isElevated ? 'السبب: حركة متكررة' : 'المؤشرات ضمن المعدل الطبيعي');
    final descText = isHigh
        ? 'الضوضاء 78 dB (أعلى من 70) مع ارتفاع التعرق العصبي وانخفاض HRV.'
        : (isElevated
            ? 'زيادة طفيفة في الحركة ومعدل النبض مقارنة بالمتوسط اليومي.'
            : 'معدل النبض والتعرق العصبي والضوضاء المحيطة في وضع مريح.');

    return AppSurfaceCard(
      color: cardBg,
      borderColor: cardBorder,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIconBadge(
                icon: statusIcon,
                backgroundColor: iconBg,
                iconColor: iconColor,
                size: 52,
                iconSize: 28,
                borderRadius: 14,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'حالة التوتر الحالية • منذ ٤ دقائق',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      statusTitle,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppStatusBadge(
                      label: reasonText,
                      icon: Icons.bolt_rounded,
                      backgroundColor: iconBg,
                      textColor: iconColor,
                      fontSize: 12,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            descText,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'محاكاة:',
                style: TextStyle(
                  fontSize: 12.5,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              _buildSimulationChip(
                label: 'هادئ',
                target: StressLevel.calm,
                activeBg: AppColors.mintSoft,
                activeText: AppColors.mintText,
              ),
              _buildSimulationChip(
                label: 'مرتفع',
                target: StressLevel.elevated,
                activeBg: AppColors.amberSoft,
                activeText: AppColors.warning,
              ),
              _buildSimulationChip(
                label: 'توتر عالي',
                target: StressLevel.high,
                activeBg: AppColors.roseSoft,
                activeText: AppColors.error,
              ),
            ],
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.calmingSettings);
            },
            icon: const Icon(Icons.waves_rounded, size: 18),
            label: const Text('أدوات التهدئة'),
            style: OutlinedButton.styleFrom(
              backgroundColor: AppColors.surface,
              foregroundColor: AppColors.textPrimary,
              side: const BorderSide(color: AppColors.divider),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimulationChip({
    required String label,
    required StressLevel target,
    required Color activeBg,
    required Color activeText,
  }) {
    final isSelected = level == target;
    return InkWell(
      onTap: () => onChanged(target),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected ? activeBg : AppColors.sageSurface,
          borderRadius: BorderRadius.circular(20),
          border: isSelected
              ? Border.all(color: activeText.withValues(alpha: 0.4))
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            color: isSelected ? activeText : AppColors.primary,
          ),
        ),
      ),
    );
  }
}
