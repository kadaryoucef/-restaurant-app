import 'dart:ui';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_colors.dart';
import '../core/providers/navigation_provider.dart';

class CustomBottomNavBar extends ConsumerWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationProvider);

    return Container(
      margin: const EdgeInsets.only(bottom: 24, left: 16, right: 16),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppColors.onBackground.withOpacity(0.06),
            blurRadius: 60,
            offset: const Offset(0, 40),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 32, sigmaY: 32),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, ref, 0, 'restaurant', 'home', currentIndex),
              _buildNavItem(context, ref, 1, 'search', 'discover', currentIndex),
              _buildNavItem(context, ref, 2, 'local_mall', 'my_orders', currentIndex),
              _buildNavItem(context, ref, 3, 'person', 'my_account', currentIndex),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    WidgetRef ref,
    int index,
    String iconName,
    String labelKey,
    int currentIndex,
  ) {
    final isActive = currentIndex == index;
    final color = isActive ? AppColors.primary : AppColors.secondary;
    final bgColor = isActive ? AppColors.surfaceContainerLow : Colors.transparent;

    return GestureDetector(
      onTap: () => ref.read(navigationProvider.notifier).setIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _getIconData(iconName),
              color: color,
              size: 24,
            ),
            if (isActive)
              Text(
                labelKey.tr(),
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getIconData(String name) {
    switch (name) {
      case 'restaurant': return Icons.restaurant;
      case 'search': return Icons.search;
      case 'local_mall': return Icons.local_mall;
      case 'person': return Icons.person;
      default: return Icons.help;
    }
  }
}
