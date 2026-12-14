import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../bloc/reports_bloc.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReportsBloc()..add(const ReportsLoadData()),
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

  static final _seizureLogs = [
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 8),
      date: '2026-12-08',
      time: '10:40',
      level: 'توتر عالٍ',
      trigger: 'ضوضاء عالية',
      pulse: '112',
      noise: '79 dB',
      duration: '4 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 9),
      date: '2026-12-09',
      time: '11:15',
      level: 'مرتفع',
      trigger: 'حركة متكررة',
      pulse: '104',
      noise: '66 dB',
      duration: '3 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 10),
      date: '2026-12-10',
      time: '03:05',
      level: 'توتر عالٍ',
      trigger: 'ضوضاء عالية',
      pulse: '118',
      noise: '81 dB',
      duration: '5 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 11),
      date: '2026-12-11',
      time: '12:20',
      level: 'مرتفع',
      trigger: 'توتر',
      pulse: '101',
      noise: '64 dB',
      duration: '2 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 12),
      date: '2026-12-12',
      time: '09:50',
      level: 'توتر عالٍ',
      trigger: 'ضوضاء عالية',
      pulse: '115',
      noise: '76 dB',
      duration: '4 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 13),
      date: '2026-12-13',
      time: '02:10',
      level: 'مرتفع',
      trigger: 'حركة متكررة',
      pulse: '103',
      noise: '62 dB',
      duration: '3 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 13),
      date: '2026-12-13',
      time: '05:45',
      level: 'توتر عالٍ',
      trigger: 'ضوضاء عالية',
      pulse: '114',
      noise: '74 dB',
      duration: '4 د',
    ),
    _SeizureLogRow(
      dateObj: DateTime(2026, 12, 14),
      date: '2026-12-14',
      time: '11:05',
      level: 'مرتفع',
      trigger: 'تغيير روتين',
      pulse: '99',
      noise: '50 dB',
      duration: '2 د',
    ),
  ];

  List<_SeizureLogRow> get _filteredLogs {
    return _seizureLogs.where((log) {
      return !log.dateObj.isBefore(_fromDate) && !log.dateObj.isAfter(_toDate);
    }).toList();
  }

  String _formatDate(DateTime date) {
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$m/$d/${date.year}';
  }

  Future<void> _pickDate(bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom ? _fromDate : _toDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2028),
    );
    if (picked != null) {
      setState(() {
        if (isFrom) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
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
            child: BlocBuilder<ReportsBloc, ReportsState>(
              builder: (context, state) {
                if (state is ReportsLoading || state is ReportsGenerating) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  );
                } else if (state is ReportsLoaded) {
                  return _buildReportsContent(context);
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
        currentTab: AppNavTab.more,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildReportsContent(BuildContext context) {
    final logs = _filteredLogs;
    final highCount = logs.where((l) => l.level == 'توتر عالٍ').length;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        children: [
          _buildDateAndExportCard(context),
          const SizedBox(height: 14),
          _buildKpiGrid(
            totalCount: logs.length,
            highCount: highCount,
            topTrigger: logs.isEmpty ? '—' : 'ضوضاء',
            avgNoise: logs.isEmpty ? '—' : '69 dB',
          ),
          const SizedBox(height: 16),
          _buildSeizureLogCard(logs),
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
                  onTap: () => _pickDate(true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildDateField(
                  label: 'إلى',
                  value: _formatDate(_toDate),
                  onTap: () => _pickDate(false),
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
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('جاري تجهيز تقرير PDF...'),
                        behavior: SnackBarBehavior.floating,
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
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('جاري تصدير ملف CSV...'),
                        behavior: SnackBarBehavior.floating,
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

  Widget _buildSeizureLogCard(List<_SeizureLogRow> logs) {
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
            _buildEmptyPeriodState()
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

  Widget _buildEmptyPeriodState() {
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
            style: TextStyle(
              fontSize: 12.5,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () {
              setState(() {
                _fromDate = DateTime(2026, 12, 8);
                _toDate = DateTime(2026, 12, 14);
              });
            },
            child: const Text('إعادة ضبط الفترة'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogRow(_SeizureLogRow row) {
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
              row.pulse,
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
              row.noise,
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
}

class _SeizureLogRow {
  final DateTime dateObj;
  final String date;
  final String time;
  final String level;
  final String trigger;
  final String pulse;
  final String noise;
  final String duration;

  const _SeizureLogRow({
    required this.dateObj,
    required this.date,
    required this.time,
    required this.level,
    required this.trigger,
    required this.pulse,
    required this.noise,
    required this.duration,
  });
}
