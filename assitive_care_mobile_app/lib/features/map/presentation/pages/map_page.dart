import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_surface_card.dart';
import '../../../../core/widgets/app_top_bar.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  int _selectedZoneIndex = 0;
  bool _safeZoneAlertsEnabled = true;

  static const _zones = [
    _SafeZone(
      name: 'مدرسة الرواد الابتدائية',
      address: 'الحي السابع • مدينة نصر',
      radiusMeters: 200,
      isCurrent: true,
    ),
    _SafeZone(
      name: 'المنزل',
      address: 'شارع النزهة • عمارة 14',
      radiusMeters: 150,
      isCurrent: false,
    ),
    _SafeZone(
      name: 'مركز الرعاية والتأهيل',
      address: 'شارع الطيران • القاهرة',
      radiusMeters: 180,
      isCurrent: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final activeZone = _zones[_selectedZoneIndex];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          const AppTopBar(title: 'الخريطة والموقع'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMapCanvasCard(activeZone),
                  const SizedBox(height: 16),
                  _buildCurrentStatusCard(activeZone),
                  const SizedBox(height: 16),
                  const Text(
                    'المناطق الآمنة المحفوظة',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(_zones.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _buildZoneCard(index, _zones[index]),
                    );
                  }),
                  const SizedBox(height: 6),
                  _buildAlertToggleCard(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const AppBottomNavBar(
        currentTab: AppNavTab.map,
        alertBadgeCount: 3,
      ),
    );
  }

  Widget _buildMapCanvasCard(_SafeZone zone) {
    return AppSurfaceCard(
      borderRadius: 20,
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 230,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: AppColors.sageSurface,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(double.infinity, 230),
                painter: _MapGridPainter(),
              ),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.14),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.45),
                    width: 1.8,
                  ),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x26000000),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'أ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.cardShadow,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      zone.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
              PositionedDirectional(
                top: 12,
                start: 12,
                child: AppStatusBadge(
                  label: 'GPS نشط • CareWatch v2',
                  icon: Icons.gps_fixed_rounded,
                  backgroundColor: AppColors.surface,
                  textColor: AppColors.primaryDark,
                  fontSize: 11.5,
                ),
              ),
              PositionedDirectional(
                bottom: 12,
                end: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'نطاق الأمان: ${zone.radiusMeters} متر',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentStatusCard(_SafeZone zone) {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const AppIconBadge(
            icon: Icons.location_on_outlined,
            backgroundColor: AppColors.mintSoft,
            iconColor: AppColors.mintText,
            size: 44,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  zone.name,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${zone.address} • آخر تحديث الآن',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const AppStatusBadge(
            label: 'داخل النطاق',
            backgroundColor: AppColors.mintSoft,
            textColor: AppColors.mintText,
          ),
        ],
      ),
    );
  }

  Widget _buildZoneCard(int index, _SafeZone zone) {
    final isSelected = _selectedZoneIndex == index;
    return AppSurfaceCard(
      borderRadius: 16,
      borderColor: isSelected ? AppColors.primary : null,
      color: isSelected ? AppColors.sageSurface : AppColors.surface,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      onTap: () => setState(() => _selectedZoneIndex = index),
      child: Row(
        children: [
          AppIconBadge(
            icon: zone.isCurrent
                ? Icons.school_outlined
                : (index == 1
                    ? Icons.home_outlined
                    : Icons.local_hospital_outlined),
            backgroundColor:
                isSelected ? AppColors.surface : AppColors.sageSurface,
            iconColor: AppColors.primary,
            size: 40,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  zone.name,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${zone.address} • نطاق ${zone.radiusMeters} م',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (zone.isCurrent)
            const AppStatusBadge(
              label: 'الحالية',
              backgroundColor: AppColors.mintSoft,
              textColor: AppColors.mintText,
            ),
        ],
      ),
    );
  }

  Widget _buildAlertToggleCard() {
    return AppSurfaceCard(
      borderRadius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const AppIconBadge(
            icon: Icons.notifications_active_outlined,
            backgroundColor: AppColors.infoSoft,
            iconColor: AppColors.secondary,
            size: 40,
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تنبيه الخروج من المنطقة الآمنة',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'إرسال إشعار فوري عند مغادرة النطاق المحدد',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _safeZoneAlertsEnabled,
            onChanged: (v) => setState(() => _safeZoneAlertsEnabled = v),
          ),
        ],
      ),
    );
  }
}

class _SafeZone {
  final String name;
  final String address;
  final int radiusMeters;
  final bool isCurrent;

  const _SafeZone({
    required this.name,
    required this.address,
    required this.radiusMeters,
    required this.isCurrent,
  });
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.65)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;

    final minorPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (double y = 30; y < size.height; y += 45) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 12), minorPaint);
    }
    for (double x = 40; x < size.width; x += 65) {
      canvas.drawLine(Offset(x, 0), Offset(x - 16, size.height), minorPaint);
    }

    canvas.drawLine(
      Offset(0, size.height * 0.36),
      Offset(size.width, size.height * 0.56),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.38, 0),
      Offset(size.width * 0.62, size.height),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
