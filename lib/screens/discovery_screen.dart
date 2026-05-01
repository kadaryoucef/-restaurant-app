import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            slivers: [
              _buildHeader(),
              SliverPadding(
                padding: const EdgeInsets.all(24.0),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    _buildRecentSearches(),
                    const SizedBox(height: 32),
                    _buildPopularCategories(),
                    const SizedBox(height: 32),
                    _buildTrendingSection(),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'discover'.tr(),
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 16),
            _buildAnimatedSearchBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'search_placeholder'.tr(),
          prefixIcon: const Icon(Icons.search, color: AppColors.primary),
          suffixIcon: IconButton(
            icon: const Icon(Icons.tune, color: AppColors.primary),
            onPressed: () => _showFilterSheet(),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  Widget _buildRecentSearches() {
    final recent = ['شاورما', 'برغر دجاج', 'تاكو حار', 'حلويات دزيرية'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(onPressed: () {}, child: Text('view_all'.tr(), style: const TextStyle(color: AppColors.primary))),
            Text('recent_searches'.tr(), style: Theme.of(context).textTheme.titleLarge),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: recent.map((item) => ActionChip(
            label: Text(item),
            onPressed: () {},
            backgroundColor: Theme.of(context).colorScheme.surface,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
            side: BorderSide(color: AppColors.primary.withValues(alpha: 0.1)),
          )).toList(),
        ),
      ],
    );
  }

  Widget _buildPopularCategories() {
    final categories = [
      {'name': 'بيتزا', 'icon': Icons.local_pizza, 'color': Colors.orange},
      {'name': 'برغر', 'icon': Icons.lunch_dining, 'color': Colors.red},
      {'name': 'سوشي', 'icon': Icons.set_meal, 'color': Colors.blue},
      {'name': 'قهوة', 'icon': Icons.coffee, 'color': Colors.brown},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('popular_categories'.tr(), style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 80,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return Container(
              decoration: ShapeDecoration(
                color: (cat['color'] as Color).withValues(alpha: 0.1),
                shape: const CraveCardShape(),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(cat['icon'] as IconData, color: cat['color'] as Color),
                  const SizedBox(width: 8),
                  Text(cat['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTrendingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('featured_restaurants'.tr(), style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        // Simplified list for discovery
        _buildTrendingCard('كويك بايت', '4.7', 'https://lh3.googleusercontent.com/aida-public/AB6AXuDQ7W-vX_79fN28-uIoyC8YkX9K9mN-v_v4vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8'),
      ],
    );
  }

  Widget _buildTrendingCard(String name, String rating, String img) {
    return Container(
      width: double.infinity,
      height: 150,
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
        shadows: [BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20))],
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(rating, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                    ],
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    ),
                    child: Text('view_all'.tr()),
                  ),
                ],
              ),
            ),
          ),
          ClipRRect(
            borderRadius: const BorderRadius.only(topRight: Radius.circular(40), bottomLeft: Radius.circular(40)),
             child: CachedNetworkImage(imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCKpZ_m_X_79fN28-uIoyC8YkX9K9mN-v_v4vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8vV4Y8', width: 120, height: 150, fit: BoxFit.cover, errorWidget: (c,u,e) => Container(color: Colors.grey)),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 24),
            Text('filter_title'.tr(), style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 32),
            Text('price_range'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
            RangeSlider(values: const RangeValues(200, 5000), min: 0, max: 10000, onChanged: (v) {}),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                ),
                child: Text('apply_filters'.tr(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
