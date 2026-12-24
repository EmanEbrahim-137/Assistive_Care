import 'package:assitive_care_mobile_app/features/smart_watch/presentation/bloc/smart_watch_bloc.dart';
import 'package:assitive_care_mobile_app/features/smart_watch/presentation/bloc/smart_watch_event.dart';
import 'package:assitive_care_mobile_app/features/smart_watch/presentation/bloc/smart_watch_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_colors.dart';

class SmartWatchPage extends StatelessWidget {
  const SmartWatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WatchBloc()..add(const WatchLoadData()),
      child: const SmartWatchView(),
    );
  }
}

class SmartWatchView extends StatelessWidget {
  const SmartWatchView({super.key});

  static const Map<String, String> _labels = {
    'fallDetection': 'اكتشاف السقوط',
    'unusualMotion': 'رصد الحركة غير المعتادة',
    'calmAlerts': 'تنبيهات حسية هادئة',
    'continuousGps': 'تتبع GPS المستمر',
    'schoolMode': 'وضع المدرسة',
  };

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<WatchBloc, WatchState>(
          builder: (context, state) {
            if (state is WatchInitial || state is WatchLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is WatchError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.black54),
                ),
              );
            }

            final loaded = state as WatchLoaded;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (Navigator.canPop(context))
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.arrow_forward_ios, size: 18),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'الساعة الذكية',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _deviceCard(primary),
                        const SizedBox(height: 22),
                        const Text(
                          'إعدادات الساعة',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ...loaded.settings.entries.map(
                          (entry) => _switchTile(context, entry.key, entry.value),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 52,
                          child: ElevatedButton.icon(
                            onPressed: loaded.syncing
                                ? null
                                : () {
                                    context
                                        .read<WatchBloc>()
                                        .add(const WatchSyncPressed());
                                  },
                            icon: loaded.syncing
                                ? const SizedBox(
                                    height: 18,
                                    width: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Icon(Icons.sync, size: 20),
                            label: Text(
                              loaded.syncing ? 'جاري المزامنة...' : 'مزامنة الآن',
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _deviceCard(Color primary) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.watch_outlined, color: primary),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CareWatch v2',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'متصلة · 82% · آخر مزامنة من دقيقتين',
                  style: TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _switchTile(BuildContext context, String key, bool value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              _labels[key] ?? key,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: (newValue) {
              context.read<WatchBloc>().add(
                WatchToggleChanged(key: key, value: newValue),
              );
            },
          ),
        ],
      ),
    );
  }
}
