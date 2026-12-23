import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/offline_stale_banner.dart';
import '../bloc/calming_settings_bloc.dart';

class CalmingSettingsPage extends StatelessWidget {
  const CalmingSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CalmingSettingsBloc()..add(const CalmingSettingsLoadData()),
      child: const CalmingSettingsView(),
    );
  }
}

class CalmingSettingsView extends StatefulWidget {
  const CalmingSettingsView({super.key});

  @override
  State<CalmingSettingsView> createState() => _CalmingSettingsViewState();
}

class _CalmingSettingsViewState extends State<CalmingSettingsView> {
  bool _isPreviewing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.calmingSettingsTitle,
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocBuilder<CalmingSettingsBloc, CalmingSettingsState>(
              builder: (context, state) {
                if (state is CalmingSettingsLoading) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is CalmingSettingsLoaded) {
                  return _buildSettingsContent(context, state);
                } else if (state is CalmingSettingsError) {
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

  Widget _buildSettingsContent(
    BuildContext context,
    CalmingSettingsLoaded state,
  ) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OfflineStaleBanner(
            isOffline: state.isOffline,
            isStale: state.isStale,
            lastUpdated: state.lastUpdated,
            onRetry: () => context.read<CalmingSettingsBloc>().add(
              const CalmingSettingsLoadData(),
            ),
          ),
          _buildProtectionBanner(),
          const SizedBox(height: 16),
          _buildVibrationCard(context, state),
          const SizedBox(height: 14),
          _buildSoundCard(context, state),
          const SizedBox(height: 14),
          _buildAudioRecordingCard(context, state),
        ],
      ),
    );
  }

  Widget _buildProtectionBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.infoSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFD2E0EC)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.verified_user_outlined,
            color: AppColors.secondary,
            size: 20,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'حماية: ',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextSpan(
                    text: 'الاهتزاز والصوت ممكن يزعجوا الطفل الحساس حسيًّا، عشان كده الإعدادات دي OFF من الأول.',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
              style: TextStyle(fontSize: 13, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVibrationCard(
    BuildContext context,
    CalmingSettingsLoaded state,
  ) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AppIconBadge(
            icon: Icons.vibration_rounded,
            backgroundColor: AppColors.infoSoft,
            iconColor: AppColors.secondary,
            size: 44,
            iconSize: 22,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'الاهتزاز المهدئ',
                  style: TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'نبضات اهتزاز بطيئة وقت التوتر العالي',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      state.enableVibrations
                          ? Icons.play_circle_outline_rounded
                          : Icons.pause_rounded,
                      size: 14,
                      color: state.enableVibrations
                          ? AppColors.mintText
                          : AppColors.textSecondary,
                    ),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        state.enableVibrations
                            ? 'مفعّل'
                            : 'مقفول (الوضع الافتراضي)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: state.enableVibrations
                              ? AppColors.mintText
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Switch(
            value: state.enableVibrations,
            onChanged: (value) {
              context.read<CalmingSettingsBloc>().add(
                CalmingSettingsUpdate(enableVibrations: value),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSoundCard(BuildContext context, CalmingSettingsLoaded state) {
    final volumePct = (state.soundVolume * 100).round();
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppIconBadge(
                icon: Icons.music_note_rounded,
                backgroundColor: AppColors.infoSoft,
                iconColor: AppColors.secondary,
                size: 44,
                iconSize: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'الصوت المهدئ',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      'تشغيل تسجيل صوتي هادي من سماعة الساعة',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          state.enableSounds
                              ? Icons.play_circle_outline_rounded
                              : Icons.pause_rounded,
                          size: 14,
                          color: state.enableSounds
                              ? AppColors.mintText
                              : AppColors.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            state.enableSounds
                                ? 'مفعّل'
                                : 'مقفول (الوضع الافتراضي)',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: state.enableSounds
                                  ? AppColors.mintText
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Switch(
                value: state.enableSounds,
                onChanged: (value) {
                  context.read<CalmingSettingsBloc>().add(
                    CalmingSettingsUpdate(enableSounds: value),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'مستوى الصوت %$volumePct',
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: state.enableSounds
                  ? AppColors.primary
                  : const Color(0xFFD5DAD7),
              inactiveTrackColor: const Color(0xFFEAEDEB),
              thumbColor: state.enableSounds
                  ? AppColors.primary
                  : const Color(0xFFDDE1DE),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            ),
            child: Slider(
              value: state.soundVolume,
              onChanged: (value) {
                context.read<CalmingSettingsBloc>().add(
                  CalmingSettingsUpdate(soundVolume: value),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioRecordingCard(
    BuildContext context,
    CalmingSettingsLoaded state,
  ) {
    final uploadedName = state.audioRecordingName;

    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'التسجيل الصوتي المهدئ',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'مثلاً صوت الأم بتقول جملة مطمئنة، أو موسيقى هادية (MP3 / WAV)',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          if (uploadedName == null)
            InkWell(
              onTap: () {
                setState(() => _isPreviewing = false);
                context.read<CalmingSettingsBloc>().add(
                  const CalmingSettingsUpdate(
                    audioRecordingName: 'صوت_الأم_مطمئن.mp3',
                  ),
                );
              },
              borderRadius: BorderRadius.circular(14),
              child: CustomPaint(
                painter: const _DashedBorderPainter(
                  color: AppColors.primaryLight,
                  borderRadius: 14,
                ),
                child: Container(
                  height: 58,
                  alignment: Alignment.center,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.file_upload_outlined,
                        color: AppColors.primaryDark,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'اضغط لرفع تسجيل صوتي',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.sageSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.sageBorder),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const AppIconBadge(
                        icon: Icons.audiotrack_rounded,
                        backgroundColor: AppColors.surface,
                        iconColor: AppColors.primary,
                        size: 38,
                        iconSize: 19,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              uploadedName,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              _isPreviewing
                                  ? 'جاري تشغيل المعاينة...'
                                  : 'جاهز للمزامنة مع الساعة • 0:18',
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() => _isPreviewing = !_isPreviewing);
                          },
                          icon: Icon(
                            _isPreviewing
                                ? Icons.stop_rounded
                                : Icons.play_arrow_rounded,
                            size: 18,
                          ),
                          label: Text(_isPreviewing ? 'إيقاف' : 'معاينة'),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.surface,
                            foregroundColor: AppColors.primaryDark,
                            side: const BorderSide(color: AppColors.sageBorder),
                            padding: const EdgeInsets.symmetric(vertical: 9),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            setState(() => _isPreviewing = false);
                            context.read<CalmingSettingsBloc>().add(
                              const CalmingSettingsUpdate(
                                clearAudioRecording: true,
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                          ),
                          label: const Text('حذف'),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.roseCardBg,
                            foregroundColor: AppColors.error,
                            side: const BorderSide(color: AppColors.roseBorder),
                            padding: const EdgeInsets.symmetric(vertical: 9),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double borderRadius;

  const _DashedBorderPainter({required this.color, required this.borderRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(borderRadius),
    );
    final path = Path()..addRRect(rrect);

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final PathMetric metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) => false;
}
