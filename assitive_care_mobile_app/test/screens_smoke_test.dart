import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:assitive_care_mobile_app/core/theme/app_theme.dart';
import 'package:assitive_care_mobile_app/features/aac_cards/presentation/bloc/aac_cards_bloc.dart';
import 'package:assitive_care_mobile_app/features/aac_cards/presentation/pages/aac_cards_page.dart';
import 'package:assitive_care_mobile_app/features/activity_health/presentation/bloc/activity_health_bloc.dart';
import 'package:assitive_care_mobile_app/features/activity_health/presentation/pages/activity_health_page.dart';
import 'package:assitive_care_mobile_app/features/alerts/presentation/bloc/alerts_bloc.dart';
import 'package:assitive_care_mobile_app/features/alerts/presentation/pages/alerts_page.dart';
import 'package:assitive_care_mobile_app/features/analytics/presentation/bloc/analytics_bloc.dart';
import 'package:assitive_care_mobile_app/features/analytics/presentation/pages/analytics_page.dart';
import 'package:assitive_care_mobile_app/features/assistant_medications/presentation/bloc/assistant_medications_bloc.dart';
import 'package:assitive_care_mobile_app/features/assistant_medications/presentation/pages/assistant_medications_page.dart';
import 'package:assitive_care_mobile_app/features/calming_settings/presentation/bloc/calming_settings_bloc.dart';
import 'package:assitive_care_mobile_app/features/calming_settings/presentation/pages/calming_settings_page.dart';
import 'package:assitive_care_mobile_app/features/home/presentation/bloc/home_bloc.dart';
import 'package:assitive_care_mobile_app/features/home/presentation/pages/home_page.dart';
import 'package:assitive_care_mobile_app/features/map/presentation/pages/map_page.dart';
import 'package:assitive_care_mobile_app/features/monitoring/presentation/bloc/monitoring_bloc.dart';
import 'package:assitive_care_mobile_app/features/monitoring/presentation/pages/monitoring_page.dart';
import 'package:assitive_care_mobile_app/features/more/presentation/pages/more_page.dart';
import 'package:assitive_care_mobile_app/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:assitive_care_mobile_app/core/utils/app_router.dart';
import 'package:assitive_care_mobile_app/features/assistant_medications/presentation/bloc/nutrition_bloc.dart';
import 'package:assitive_care_mobile_app/features/splash/presentation/pages/splash_page.dart';
import 'package:assitive_care_mobile_app/features/reports/presentation/pages/reports_page.dart';

Widget _wrapScreen(Widget screen) {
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
      theme: AppTheme.lightTheme,
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
      home: screen,
    ),
  );
}

void main() {
  final screens = <(String, Widget, String)>[
    ('HomePage', const HomePage(), 'سلامة أحمد'),
    ('MonitoringPage', const MonitoringPage(), 'المتابعة اللحظية'),
    ('MapPage', const MapPage(), 'الخريطة والموقع'),
    ('MorePage', const MorePage(), 'المزيد'),
    ('AlertsPage', const AlertsPage(), 'التنبيهات'),
    ('ActivityHealthPage', const ActivityHealthPage(), 'النشاط والصحة'),
    ('CalmingSettingsPage', const CalmingSettingsPage(), 'إعدادات التهدئة'),
    (
      'AssistantMedicationsPage (Assistant)',
      const AssistantMedicationsPage(initialTabIndex: 0),
      'المساعد والأدوية',
    ),
    (
      'AssistantMedicationsPage (Medications)',
      const AssistantMedicationsPage(initialTabIndex: 1),
      'جدول الأدوية اليوم',
    ),
    ('AnalyticsPage', const AnalyticsPage(), 'التحليلات'),
    ('AacCardsPage', const AacCardsPage(), 'كروت التواصل AAC'),
    ('ReportsPage', const ReportsPage(), 'التقارير'),
  ];

  for (final entry in screens) {
    testWidgets('${entry.$1} renders without overflow or error', (tester) async {
      tester.view.physicalSize = const Size(400, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapScreen(entry.$2));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text(entry.$3), findsAtLeastNWidgets(1));
      await tester.pump();
    });
  }

  testWidgets('Alerts feedback flow reveals 5 child state chips and saves',
      (tester) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_wrapScreen(const AlertsPage()));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    await tester.tap(find.text('نعم').first);
    await tester.pumpAndSettle();

    expect(find.text('الحالة الفعلية للطفل:'), findsOneWidget);
    expect(find.text('نوبة غضب'), findsOneWidget);

    await tester.tap(find.text('نوبة غضب').first);
    await tester.pumpAndSettle();

    expect(find.text('شكرًا لتقييمك'), findsOneWidget);
    expect(find.text('تعديل'), findsOneWidget);
  });

  testWidgets('Calming upload reveals preview and delete actions',
      (tester) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_wrapScreen(const CalmingSettingsPage()));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('اضغط لرفع تسجيل صوتي'));
    await tester.tap(find.text('اضغط لرفع تسجيل صوتي'));
    await tester.pumpAndSettle();

    expect(find.text('معاينة'), findsOneWidget);
    expect(find.text('حذف'), findsOneWidget);
  });

  testWidgets('AAC watch buttons cycle current card 1/4 to 2/4',
      (tester) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(_wrapScreen(const AacCardsPage()));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('الكارت الحالي 1/4'), findsOneWidget);

    await tester.ensureVisible(find.text('زر 3'));
    await tester.tap(find.text('زر 3'));
    await tester.pumpAndSettle();

    expect(find.text('الكارت الحالي 2/4'), findsOneWidget);
  });

  testWidgets('SplashPage animates AutiGuard logo and transitions to HomePage',
      (tester) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      MultiBlocProvider(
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
          theme: AppTheme.lightTheme,
          builder: (context, child) => Directionality(
            textDirection: TextDirection.rtl,
            child: child ?? const SizedBox.shrink(),
          ),
          initialRoute: AppRouter.splash,
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(SplashPage), findsOneWidget);
    expect(find.text('رعاية ذكية ومتابعة لحظية مطمئنة'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2500));
    await tester.pumpAndSettle();

    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text('سلامة أحمد'), findsOneWidget);
  });

  testWidgets('Chatbot handles nutrition query with live water & meal actions',
      (tester) async {
    tester.view.physicalSize = const Size(400, 860);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      _wrapScreen(const AssistantMedicationsPage(initialTabIndex: 0)),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    await tester.tap(find.text('إيه خطة التغذية والوجبات النهارده؟'));
    await tester.pumpAndSettle();

    expect(find.text('التغذية والسوائل اليوم'), findsOneWidget);
    expect(find.text('الماء: 4/8 أكواب'), findsOneWidget);

    await tester.ensureVisible(find.text('+ كوب ماء'));
    await tester.tap(find.text('+ كوب ماء'));
    await tester.pumpAndSettle();

    expect(find.text('الماء: 5/8 أكواب'), findsOneWidget);
  });
}
