import 'package:flutter/material.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/monitoring/presentation/pages/monitoring_page.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/activity_health/presentation/pages/activity_health_page.dart';
import '../../features/calming_settings/presentation/pages/calming_settings_page.dart';
import '../../features/assistant_medications/presentation/pages/assistant_medications_page.dart';
import '../../features/analytics/presentation/pages/analytics_page.dart';
import '../../features/aac_cards/presentation/pages/aac_cards_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/map/presentation/pages/map_page.dart';
import '../../features/more/presentation/pages/more_page.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String home = '/';
  static const String monitoring = '/monitoring';
  static const String map = '/map';
  static const String alerts = '/alerts';
  static const String more = '/more';
  static const String activityHealth = '/activity-health';
  static const String calmingSettings = '/calming-settings';
  static const String calmingTools = '/calming-tools';
  static const String assistantMedications = '/assistant-medications';
  static const String medications = '/medications';
  static const String nutrition = '/nutrition';
  static const String analytics = '/analytics';
  static const String aacCards = '/aac-cards';
  static const String reports = '/reports';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case home:
        return PageRouteBuilder(
          pageBuilder: (_, _, _) => const HomePage(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        );
      case monitoring:
        return MaterialPageRoute(builder: (_) => const MonitoringPage());
      case map:
        return MaterialPageRoute(builder: (_) => const MapPage());
      case alerts:
        return MaterialPageRoute(builder: (_) => const AlertsPage());
      case more:
        return MaterialPageRoute(builder: (_) => const MorePage());
      case activityHealth:
        return MaterialPageRoute(builder: (_) => const ActivityHealthPage());
      case calmingSettings:
      case calmingTools:
        return MaterialPageRoute(builder: (_) => const CalmingSettingsPage());
      case assistantMedications:
        return MaterialPageRoute(
          builder: (_) => const AssistantMedicationsPage(initialTabIndex: 0),
        );
      case medications:
        return MaterialPageRoute(
          builder: (_) => const AssistantMedicationsPage(initialTabIndex: 1),
        );
      case analytics:
        return MaterialPageRoute(builder: (_) => const AnalyticsPage());
      case aacCards:
        return MaterialPageRoute(builder: (_) => const AacCardsPage());
      case reports:
        return MaterialPageRoute(builder: (_) => const ReportsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
