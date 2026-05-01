import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/favorites_provider.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoritesProvider).favoriteRestaurantIds;

    return Scaffold(
      appBar: AppBar(
        title: Text('favorites'.tr(), style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: favIds.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: favIds.length,
              itemBuilder: (context, index) {
                final id = favIds.elementAt(index);
                return _buildFavCard(context, ref, id);
              },
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.favorite_border, size: 80, color: AppColors.secondary),
          const SizedBox(height: 16),
          Text('no_favorites'.tr(), style: const TextStyle(color: AppColors.secondary)),
        ],
      ),
    );
  }

  Widget _buildFavCard(BuildContext context, WidgetRef ref, String id) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
        shadows: [BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20))],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: CachedNetworkImage(
            imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCKpZ_m_X_79fN28-uIoyC8YkX9K9mN-v_v4vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8',
            width: 60,
            height: 60,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(id, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: const Text('أصناف متنوعة • 30-40 دقيقة'),
        trailing: IconButton(
          icon: const Icon(Icons.favorite, color: AppColors.primary),
          onPressed: () => ref.read(favoritesProvider.notifier).toggleRestaurant(id),
        ),
      ),
    );
  }
}
