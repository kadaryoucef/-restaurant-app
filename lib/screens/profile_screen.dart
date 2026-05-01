import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/theme_provider.dart';
import '../core/providers/auth_provider.dart';
import 'favorites_screen.dart';
import 'order_history_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 48),
            _buildProfileHero(context, user),
            const SizedBox(height: 32),
            _buildThemeToggle(context, ref),
            const SizedBox(height: 32),
            _buildBentoGrid(context, ref),
            const SizedBox(height: 32),
            _buildPromoBanner(context),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHero(BuildContext context, UserProfile? user) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
        shadows: [
          BoxShadow(
            color: Color(0x0A4D2124),
            blurRadius: 60,
            offset: Offset(0, 40),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  user?.name ?? 'إسم المستخدم',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      user?.email ?? 'youcef@example.com',
                      style: const TextStyle(color: AppColors.secondary),
                    ),
                    const Icon(Icons.email_outlined, size: 16, color: AppColors.secondary),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    _buildBadge('points'.tr(args: ['2450']), AppColors.onSurfaceVariant),
                    const SizedBox(width: 8),
                    _buildBadge('Gold Member', AppColors.primary),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          Hero(
            tag: 'profile_pic',
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary, width: 4),
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: user?.profileImg ?? 'https://via.placeholder.com/150',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildThemeToggle(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      decoration: ShapeDecoration(
        color: Theme.of(context).colorScheme.surface,
        shape: const CraveCardShape(),
        shadows: const [BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Switch(
            value: isDark,
            onChanged: (v) => ref.read(themeProvider.notifier).toggleTheme(),
            activeColor: AppColors.primary,
          ),
          Row(
            children: [
              Text('theme_mode'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(width: 12),
              Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBentoGrid(BuildContext context, WidgetRef ref) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const OrderHistoryScreen())),
          child: _buildBentoItem(context, Icons.local_mall_outlined, 'my_orders'.tr(), 'تتبع طلباتك الحالية والسابقة', AppColors.primary, true),
        ),
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen())),
          child: _buildBentoItem(context, Icons.favorite_outline, 'favorites'.tr(), 'وجباتك ومطاعمك المفضلة', AppColors.primary, false),
        ),
        _buildBentoItem(context, Icons.settings_outlined, 'settings'.tr(), 'إدارة الحساب والإخطارات', AppColors.secondary, false),
        _buildLogoutItem(context, ref),
      ],
    );
  }

  Widget _buildLogoutItem(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () => ref.read(authProvider.notifier).logout(),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const ShapeDecoration(
          color: Colors.white,
          shape: CraveCardShape(),
          shadows: [BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Icon(Icons.logout, color: AppColors.error, size: 28),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('logout'.tr(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: AppColors.error)),
                const SizedBox(height: 4),
                const Text('نأمل أن نراك قريباً', style: TextStyle(color: AppColors.secondary, fontSize: 11), textAlign: TextAlign.right),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBentoItem(BuildContext context, IconData icon, String title, String subtitle, Color color, bool isLow) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: ShapeDecoration(
        color: isLow ? AppColors.surfaceContainerLow : Colors.white,
        shape: const CraveCardShape(),
        shadows: isLow ? [] : [
          const BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppColors.secondary, fontSize: 11), textAlign: TextAlign.right),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPromoBanner(BuildContext context) {
    return Container(
      decoration: const ShapeDecoration(
        gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryContainer]),
        shape: CraveCardShape(),
      ),
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: const ShapeDecoration(
          color: Colors.white,
          shape: CraveCardShape(),
        ),
        padding: const EdgeInsets.all(24),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'invite_friends'.tr(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'invite_subtitle'.tr(),
                    style: const TextStyle(color: AppColors.secondary),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            const Icon(Icons.card_giftcard, size: 48, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
