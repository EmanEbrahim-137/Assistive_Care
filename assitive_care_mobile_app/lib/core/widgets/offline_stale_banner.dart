import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class OfflineStaleBanner extends StatelessWidget {
  final bool isOffline;
  final bool isStale;
  final DateTime? lastUpdated;
  final VoidCallback? onRetry;

  const OfflineStaleBanner({
    super.key,
    this.isOffline = false,
    this.isStale = false,
    this.lastUpdated,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    if (!isOffline && !isStale) return const SizedBox.shrink();

    final timeLabel = lastUpdated != null
        ? '${lastUpdated!.hour.toString().padLeft(2, '0')}:${lastUpdated!.minute.toString().padLeft(2, '0')}'
        : 'المحفوظة';

    final message = isOffline
        ? 'وضع عدم الاتصال • تُعرض بيانات محفوظة ($timeLabel)'
        : 'البيانات المعروضة قديمة (آخر تحديث $timeLabel)';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.amberSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFEBD9B3)),
      ),
      child: Row(
        children: [
          Icon(
            isOffline ? Icons.cloud_off_rounded : Icons.schedule_rounded,
            color: AppColors.warning,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          if (onRetry != null)
            InkWell(
              onTap: onRetry,
              borderRadius: BorderRadius.circular(8),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Text(
                  'تحديث',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryDark,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
