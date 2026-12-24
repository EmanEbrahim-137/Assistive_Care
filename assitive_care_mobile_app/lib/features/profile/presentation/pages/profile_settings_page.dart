import 'package:assitive_care_mobile_app/core/constants/app_colors.dart';
import 'package:assitive_care_mobile_app/core/utils/app_router.dart';
import 'package:flutter/material.dart';

class ProfileSettingsPage extends StatelessWidget {
  const ProfileSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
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
                      'الملف والإعدادات',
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
                    _accountCard(primary),
                    const SizedBox(height: 22),
                    const Text(
                      'الصحة والرعاية',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _row(
                      context,
                      icon: Icons.medication_outlined,
                      title: 'جدول الأدوية',
                      route: AppRouter.assistantMedications,
                      primary: primary,
                    ),
                    _row(
                      context,
                      icon: Icons.monitor_heart_outlined,
                      title: 'حدود المؤشرات الحيوية',
                      primary: primary,
                    ),
                    _row(
                      context,
                      icon: Icons.assignment_outlined,
                      title: 'سجلات الرعاية',
                      primary: primary,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'الأمان والطوارئ',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _row(
                      context,
                      icon: Icons.contact_phone_outlined,
                      title: 'جهات اتصال الطوارئ',
                      route: AppRouter.emergencyContacts,
                      primary: primary,
                    ),
                    _row(
                      context,
                      icon: Icons.map_outlined,
                      title: 'المناطق الآمنة',
                      route: AppRouter.sos,
                      primary: primary,
                    ),
                    _row(
                      context,
                      icon: Icons.watch_outlined,
                      title: 'الساعة الذكية',
                      route: AppRouter.smartWatch,
                      primary: primary,
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'الحساب والدعم',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _row(
                      context,
                      icon: Icons.child_care_outlined,
                      title: 'ملف الطفل',
                      route: AppRouter.childProfile,
                      primary: primary,
                    ),
                    _row(
                      context,
                      icon: Icons.help_outline,
                      title: 'المساعدة والدعم',
                      primary: primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _accountCard(Color primary) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Text(
              'س',
              style: TextStyle(
                color: primary,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سارة محمد',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'مقدّم الرعاية الأساسي',
                  style: TextStyle(fontSize: 12.5, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color primary,
    String? route,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            if (route != null) {
              Navigator.pushNamed(context, route);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('مش متاح في النسخة التجريبية'),
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            child: Row(
              children: [
                Icon(icon, size: 20, color: primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_left_rounded,
                  size: 20,
                  color: Colors.black26,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
