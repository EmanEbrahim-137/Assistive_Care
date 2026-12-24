import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_router.dart';
import 'core/services/local_cache_service.dart';
import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/monitoring/presentation/bloc/monitoring_bloc.dart';
import 'features/alerts/presentation/bloc/alerts_bloc.dart';
import 'features/activity_health/presentation/bloc/activity_health_bloc.dart';
import 'features/calming_settings/presentation/bloc/calming_settings_bloc.dart';
import 'features/assistant_medications/presentation/bloc/assistant_medications_bloc.dart';
import 'features/assistant_medications/presentation/bloc/nutrition_bloc.dart';
import 'features/analytics/presentation/bloc/analytics_bloc.dart';
import 'features/aac_cards/presentation/bloc/aac_cards_bloc.dart';
import 'features/reports/presentation/bloc/reports_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalCacheService().init();
  runApp(const AssistiveCareApp());
}

class AssistiveCareApp extends StatelessWidget {
  const AssistiveCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeBloc()),
        BlocProvider(create: (_) => MonitoringBloc()),
        BlocProvider(create: (_) => AlertsBloc()),
        BlocProvider(create: (_) => ActivityHealthBloc()),
        BlocProvider(create: (_) => CalmingSettingsBloc()),
        BlocProvider(create: (_) => AssistantMedicationsBloc()),
        BlocProvider(create: (_) => NutritionBloc()),
        BlocProvider(create: (_) => AnalyticsBloc()),
        BlocProvider(create: (_) => AacCardsBloc()),
        BlocProvider(create: (_) => ReportsBloc()),
      ],
      child: MaterialApp(
        title: 'AssistiveCare',
        theme: AppTheme.lightTheme,
        debugShowCheckedModeBanner: false,
        builder: (context, child) {
          return Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          );
        },
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
