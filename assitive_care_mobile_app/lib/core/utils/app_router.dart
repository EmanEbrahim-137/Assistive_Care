import 'package:flutter/material.dart';

import '../../features/aac_cards/presentation/pages/aac_cards_page.dart';
import '../../features/activity_health/presentation/pages/activity_health_page.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/analytics/presentation/pages/analytics_page.dart';
import '../../features/assistant_medications/presentation/pages/assistant_medications_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/sign_up_page.dart';
import '../../features/calming_settings/presentation/pages/calming_settings_page.dart';
import '../../features/child_profile/presentation/pages/child_profile_page.dart';
import '../../features/emergency_contacts/presentation/pages/emergency_contacts_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/library/presentation/pages/library_page.dart';
import '../../features/monitoring/presentation/pages/monitoring_page.dart';
import '../../features/more/presentation/pages/more_page.dart';
import '../../features/profile/presentation/pages/profile_settings_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/smart_watch/presentation/pages/smart_watch_page.dart';
import '../../features/sos/presentation/pages/sos_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signUp = '/signUp';
  static const String home = '/';
  static const String emergencyContacts = '/emergency-contacts';
  static const String sos = '/sos';
  static const String smartWatch = '/smart-watch';
  static const String childProfile = '/child-profile';
  static const String library = '/library';
  static const String profileSettings = '/profile-settings';
  static const String more = '/more';
  static const String monitoring = '/monitoring';
  static const String alerts = '/alerts';
  static const String activityHealth = '/activity-health';
  static const String calmingSettings = '/calming-settings';
  static const String assistantMedications = '/assistant-medications';
  static const String nutrition = '/nutrition';
  static const String analytics = '/analytics';
  static const String aacCards = '/aac-cards';
  static const String reports = '/reports';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return PageRouteBuilder(
          pageBuilder: (_, _, _) => const HomePage(),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 400),
        );
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashPage());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case signUp:
        return MaterialPageRoute(builder: (_) => const SignupPage());
      case emergencyContacts:
        return MaterialPageRoute(builder: (_) => const EmergencyContactsPage());
      case sos:
        return MaterialPageRoute(builder: (_) => const SosPage());
      case smartWatch:
        return MaterialPageRoute(builder: (_) => const SmartWatchPage());
      case childProfile:
        return MaterialPageRoute(builder: (_) => const ChildProfilePage());
      case library:
        return MaterialPageRoute(builder: (_) => const LibraryPage());
      case profileSettings:
        return MaterialPageRoute(builder: (_) => const ProfileSettingsPage());
      case more:
        return MaterialPageRoute(builder: (_) => const MorePage());
      case monitoring:
        return MaterialPageRoute(builder: (_) => const MonitoringPage());
      case alerts:
        return MaterialPageRoute(builder: (_) => const AlertsPage());
      case activityHealth:
        return MaterialPageRoute(builder: (_) => const ActivityHealthPage());
      case calmingSettings:
        return MaterialPageRoute(builder: (_) => const CalmingSettingsPage());
      case assistantMedications:
        return MaterialPageRoute(builder: (_) => const AssistantMedicationsPage());
      case nutrition:
        return MaterialPageRoute(builder: (_) => const AssistantMedicationsPage());
      case analytics:
        return MaterialPageRoute(builder: (_) => const AnalyticsPage());
      case aacCards:
        return MaterialPageRoute(builder: (_) => const AacCardsPage());
      case reports:
        return MaterialPageRoute(builder: (_) => const ReportsPage());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
