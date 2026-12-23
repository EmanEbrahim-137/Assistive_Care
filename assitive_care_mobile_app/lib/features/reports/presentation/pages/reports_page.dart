import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../../core/widgets/offline_stale_banner.dart';
import '../bloc/reports_bloc.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReportsBloc()
        ..add(
          ReportsLoadData(
            fromDate: DateTime(2026, 12, 8),
            toDate: DateTime(2026, 12, 14),
          ),
        ),
      child: const ReportsView(),
    );
  }
}

class ReportsView extends StatefulWidget {
  const ReportsView({super.key});

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  DateTime _fromDate = DateTime(2026, 12, 8);
  DateTime _toDate = DateTime(2026, 12, 14);

  String _formatDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$m/$d/${date.year}';
  }

  Future<void> _pickDate(BuildContext context, bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? _fromDate : _toDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2028),
    );
    if (picked != null && context.mounted) {
      setState(() {
        if (isFrom) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
      context.read<ReportsBloc>().add(
        ReportsLoadData(fromDate: _fromDate, toDate: _toDate),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(
            title: AppStrings.reportsTitle,
            showBackButton: true,
            bellBadgeCount: 3,
          ),
          Expanded(
            child: BlocConsumer<ReportsBloc, ReportsState>(
              listener: (context, state) {
                if (state is ReportsLoaded && state.lastExportedFile != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'تم تجهيز الملف: ${state.lastExportedFile}',
                      ),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is ReportsLoading || state is ReportsGenerating) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is ReportsLoaded) {
                  return _buildReportsContent(context, state);
                } else if (state is ReportsError) {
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

  Widget _buildReportsContent(BuildContext context, ReportsLoaded state) {
    final logs = state.seizureLogs;
    final highCount = logs.where((l) => l.level == 'توتر عالٍ').length;
    final avgNoise = logs.isEmpty
        ? '—'
        : '${(logs.fold<int>(0, (s, l) => s + l.noiseDb) / logs.length).round()} dB';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        children: [
          OfflineStaleBanner(
            isOffline: state.isOffline,
            isStale: state.isStale,
            lastUpdated: state.lastUpdated,
            onRetry: () => context.read<ReportsBloc>().add(
              ReportsLoadData(fromDate: _fromDate, toDate: _toDate),
            ),
          ),
          _buildDateAndExportCard(context),
          const SizedBox(height: 14),
          _buildKpiGrid(
            totalCount: logs.length,
            highCount: highCount,
            topTrigger: logs.isEmpty ? '—' : 'ضوضاء',
            avgNoise: avgNoise,
          ),
          const SizedBox(height: 16),
          _buildSeizureLogCard(context, logs),
          const SizedBox(height: 16),
          _buildReadyReportsSection(context, state.reports),
        ],
      ),
    );
  }

  Widget _buildDateAndExportCard(BuildContext context) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildDateField(
                  label: 'من',
                  value: _formatDate(_fromDate),
                  onTap: () => _pickDate(context, true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDateField(
                  label: 'إلى',
                  value: _formatDate(_toDate),
                  onTap: () => _pickDate(context, false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.read<ReportsBloc>().add(
                      ReportsExportFile(
                        format: 'pdf',
                        fromDate: _fromDate,
                        toDate: _toDate,
                      ),
                    );
                  },
                  icon: const Icon(Icons.description_outlined, size: 19),
                  label: const Text('PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6B8173),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    minimumSize: const Size(double.infinity, 46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.read<ReportsBloc>().add(
                      ReportsExportFile(
                        format: 'csv',
                        fromDate: _fromDate,
                        toDate: _toDate,
                      ),
                    );
                  },
                  icon: const Icon(Icons.table_chart_outlined, size: 19),
                  label: const Text('CSV'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.textPrimary,
                    backgroundColor: AppColors.surface,
                    side: const BorderSide(color: AppColors.divider),
                    minimumSize: const Size(double.infinity, 46),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
                const Icon(
                  Icons.calendar_today_outlined,
                  color: AppColors.textPrimary,
                  size: 17,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildKpiGrid({
    required int totalCount,
    required int highCount,
    required String topTrigger,
    required String avgNoise,
  }) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.75,
      children: [
        _buildKpiCard('عدد النوبات', '$totalCount'),
        _buildKpiCard('توتر عالٍ', '$highCount'),
        _buildKpiCard('أكثر محفز', topTrigger),
        _buildKpiCard('متوسط الضوضاء', avgNoise),
      ],
    );
  }

  Widget _buildKpiCard(String label, String value) {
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
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeizureLogCard(
    BuildContext context,
    List<SeizureLogModel> logs,
  ) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'سجل النوبات (${logs.length})',
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          if (logs.isEmpty)
            _buildEmptyPeriodState(context)
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: 560,
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          SizedBox(
                            width: 92,
                            child: Text(
                              'التاريخ',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 56,
                            child: Text(
                              'الوقت',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 82,
                            child: Text(
                              'المستوى',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 100,
                            child: Text(
                              'المحفز',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 56,
                            child: Text(
                              'النبض',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 76,
                            child: Text(
                              'الضوضاء',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 60,
                            child: Text(
                              'المدة',
                              textAlign: TextAlign.end,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    for (int i = 0; i < logs.length; i++) ...[
                      _buildLogRow(logs[i]),
                      if (i < logs.length - 1)
                        const Divider(height: 1, color: AppColors.dividerLight),
                    ],
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyPeriodState(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.dividerLight),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.event_available_rounded,
            size: 42,
            color: AppColors.primaryLight,
          ),
          const SizedBox(height: 10),
          const Text(
            'لا توجد نوبات مسجلة في هذه الفترة',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'جرّب اختيار نطاق تاريخ آخر لعرض السجل الكامل',
            style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              setState(() {
                _fromDate = DateTime(2026, 12, 8);
                _toDate = DateTime(2026, 12, 14);
              });
              context.read<ReportsBloc>().add(
                ReportsLoadData(fromDate: _fromDate, toDate: _toDate),
              );
            },
            child: const Text('إعادة ضبط الفترة'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogRow(SeizureLogModel row) {
    final isHigh = row.level == 'توتر عالٍ';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            child: Text(
              row.date,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(
            width: 56,
            child: Text(
              row.time,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(
            width: 82,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isHigh ? AppColors.amberSoft : AppColors.infoSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  row.level,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isHigh ? AppColors.warning : AppColors.secondary,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(
              row.trigger,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(
            width: 56,
            child: Text(
              '${row.pulse}',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(
            width: 76,
            child: Text(
              '${row.noiseDb} dB',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          SizedBox(
            width: 60,
            child: Text(
              row.duration,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadyReportsSection(
    BuildContext context,
    List<ReportModel> reports,
  ) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'التقارير الجاهزة',
            style: TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          ...reports.map((report) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.dividerLight),
                ),
                child: Row(
                  children: [
                    const AppIconBadge(
                      icon: Icons.summarize_outlined,
                      backgroundColor: AppColors.sageSurface,
                      iconColor: AppColors.primary,
                      size: 36,
                      iconSize: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            report.title,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Text(
                            _formatDate(report.date),
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        context.read<ReportsBloc>().add(
                          ReportsExportFile(
                            format: 'pdf',
                            fromDate: _fromDate,
                            toDate: _toDate,
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.download_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
