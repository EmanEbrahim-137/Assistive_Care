import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../utils/app_router.dart';

enum AppNavTab { home, monitoring, map, alerts, more }

class AppBottomNavBar extends StatelessWidget {
  final AppNavTab currentTab;
  final int alertBadgeCount;

  const AppBottomNavBar({
    super.key,
    required this.currentTab,
    this.alertBadgeCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    final items = <_NavItemData>[
      const _NavItemData(
        tab: AppNavTab.home,
        icon: Icons.home_outlined,
        activeIcon: Icons.home_rounded,
        label: 'الرئيسية',
      ),
      const _NavItemData(
        tab: AppNavTab.monitoring,
        icon: Icons.monitor_heart_outlined,
        activeIcon: Icons.monitor_heart,
        label: 'المتابعة',
      ),
      const _NavItemData(
        tab: AppNavTab.map,
        icon: Icons.location_on_outlined,
        activeIcon: Icons.location_on,
        label: 'الخريطة',
      ),
      _NavItemData(
        tab: AppNavTab.alerts,
        icon: Icons.notifications_none_rounded,
        activeIcon: Icons.notifications_rounded,
        label: 'التنبيهات',
        badgeCount: alertBadgeCount,
      ),
      const _NavItemData(
        tab: AppNavTab.more,
        icon: Icons.grid_view_outlined,
        activeIcon: Icons.grid_view_rounded,
        label: 'المزيد',
      ),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.navBarBackground,
        border: Border(
          top: BorderSide(color: AppColors.dividerLight, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: items.map((item) {
              final isSelected = item.tab == currentTab;
              final color = isSelected
                  ? AppColors.navBarSelected
                  : AppColors.navBarUnselected;

              return Expanded(
                child: InkWell(
                  onTap: () => _handleTap(context, item.tab),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Icon(
                            isSelected ? item.activeIcon : item.icon,
                            color: color,
                            size: 22,
                          ),
                          if (item.badgeCount > 0)
                            Positioned(
                              top: -4,
                              right: -6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1,
                                ),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFD14B4B),
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 16,
                                  minHeight: 16,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${item.badgeCount}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    height: 1.1,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          color: color,
                          fontSize: 11,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _handleTap(BuildContext context, AppNavTab tab) {
    if (tab == currentTab) return;

    switch (tab) {
      case AppNavTab.home:
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRouter.home,
          (route) => false,
        );
        break;
      case AppNavTab.monitoring:
        Navigator.pushReplacementNamed(context, AppRouter.monitoring);
        break;
      case AppNavTab.map:
        Navigator.pushReplacementNamed(context, AppRouter.map);
        break;
      case AppNavTab.alerts:
        Navigator.pushReplacementNamed(context, AppRouter.alerts);
        break;
      case AppNavTab.more:
        Navigator.pushReplacementNamed(context, AppRouter.more);
        break;
    }
  }
}

class _NavItemData {
  final AppNavTab tab;
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int badgeCount;

  const _NavItemData({
    required this.tab,
    required this.icon,
    required this.activeIcon,
    required this.label,
    this.badgeCount = 0,
  });
}
