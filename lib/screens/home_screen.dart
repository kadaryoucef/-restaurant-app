import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../widgets/language_switcher.dart';
import '../core/providers/favorites_provider.dart';
import 'restaurant_detail_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeroSection(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader(context, 'categories_title'.tr(), 'view_all'.tr()),
                  const SizedBox(height: 16),
                  _buildCategoriesGrid(),
                  const SizedBox(height: 32),
                  _buildSectionHeader(context, 'recommended_for_you'.tr(), 'view_all'.tr()),
                  const SizedBox(height: 16),
                  _buildRecommendedList(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader(context, 'featured_restaurants'.tr(), 'view_all'.tr()),
                  const SizedBox(height: 24),
                  _buildRestaurantList(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.background.withOpacity(0.8),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      title: Text(
        'app_name'.tr(),
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.w900,
          fontSize: 24,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shopping_bag_outlined, color: AppColors.primary),
        ),
      ],
      leading: const LanguageSwitcher(),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.headlineLarge,
                  children: [
                    TextSpan(text: 'hero_title'.tr(args: [''])),
                    TextSpan(
                      text: context.locale.languageCode == 'ar' ? 'الجزائر' : 'Algeria',
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'hero_subtitle'.tr(),
                style: const TextStyle(color: AppColors.secondary, fontSize: 16),
              ),
              const SizedBox(height: 24),
              _buildSearchBar(context),
            ],
          ),
          Positioned(
            left: -20,
            bottom: -20,
            child: Opacity(
              opacity: 0.2,
              child: Transform.rotate(
                angle: -0.2,
                child: CachedNetworkImage(
                  imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAqXHqZtS5z0GDda44GtbIK3ZzoPwX5olSIy331br5uqseNNYWvPeGPAtASU8WVrKaboROIZ5TaSQ0VO4w3Mrdi2XrdXQDMBhrZtlpPS_svAY6TOV-F8CJ1467EuPE1ilOHZKmwvwSGJJnyJU_lgp1NMo8EDjADeNxh0UeLwuN8QdIaehe9cZ_bHNu-xW1FV-NJixl6Z8dBFJGsfA3adT2ybRML98fYXWElI9KmC0i7sJ4QVaeFGr3YcYixbc4Mj2CQ7-E7Mqe1dQw',
                  width: 150,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.onBackground.withOpacity(0.06),
            blurRadius: 60,
            offset: const Offset(0, 40),
          ),
        ],
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Icon(Icons.search, color: AppColors.secondary),
          ),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'search_placeholder'.tr(),
                border: InputBorder.none,
                hintStyle: const TextStyle(color: AppColors.secondary),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(context.locale.languageCode == 'ar' ? 'بحث' : 'Search'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String actionText) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton.icon(
          onPressed: () {},
          label: Text(actionText, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
          icon: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primary),
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ],
    );
  }

  Widget _buildRecommendedList(BuildContext context) {
    final items = [
      {'name': 'برغر كلاسيك', 'price': '850', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAF3giErMwPeI88MsP6djeDa0ydgofihJeHTVuLScBqj9sFRY6MLIZKPQtMIZQnvwGgOt529SG4inqSy_sIn6LbRMH5ch85hC0rGZ1G-28uOo8ItruyJkqqt0KpBrdqrd-Xzo3V23fqMBoJv-uH2ojsuIl2_p1YgM9qmlLaQIxIbrwiNKvD7oPtsi985QmWdsT8S5twPvfKsxmWoXC3M-RQBeXX6w7afGOaSJT5wL2uS9COUdu30k2UNNgx5-9R0Nb7qzabXMwq-7A'},
      {'name': 'بيتزا مارغريتا', 'price': '1200', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDUh6tGge0w1nfR63C6--ek8K5AYR5xkYBSNyvrMjI2riCigJXu6meu-CGlbNf-M2nrvMFgDvApaLm6gAEt-dS6pJM_B-Q6zQwdPmNQHYlhROK3K-aPJSOirQu_pXfIrXA3RxzOfTKHjStRFeP_H51vJ0kZY807WDDIkoP8RWKoJnTedygx4_muVf1MaQxSARO9NI3224osO7YVLLjOeV2JP-jNdUusNt5j8UXl6KTNZw9PHUN-LPLyJpD7BVddL4Xnn7WEyAATOzw'},
    ];

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Container(
            width: 250,
            margin: const EdgeInsets.only(left: 16),
            decoration: ShapeDecoration(
              color: AppColors.surfaceContainerLowest,
              shape: const CraveCardShape(),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(items[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${items[index]['price']} DZD', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
                ClipRRect(
                  borderRadius: const BorderRadius.only(topRight: Radius.circular(40), bottomLeft: Radius.circular(40)),
                  child: CachedNetworkImage(
                    imageUrl: items[index]['img']!,
                    width: 100,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesGrid() {
    final categories = [
      {'title': 'تقليدي', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDMPNtSN-WBzfzLXMgcVHFz48uNNAr4NewfNIYkGDOH2n46AyOFGfev0LQ9acreTa0jNCUIQjjtfddsGOGFTL32jN17khNReErWyFb03O_zEpzIVtvLOlR-bn-4fxJONJpTzZWo05zf587famn0kpFJvip8CvuGNVz9NcWILGAannjdx4Ro4CbuYqDpLWTrWfmrCgvZJ4VJh1gW5g3U4NET893CMQUinyg0W3HdFrHxwrALJE0oCVmfF-w7oZVyM84by9_whcH25FM'},
      {'title': 'بيتزا', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDUh6tGge0w1nfR63C6--ek8K5AYR5xkYBSNyvrMjI2riCigJXu6meu-CGlbNf-M2nrvMFgDvApaLm6gAEt-dS6pJM_B-Q6zQwdPmNQHYlhROK3K-aPJSOirQu_pXfIrXA3RxzOfTKHjStRFeP_H51vJ0kZY807WDDIkoP8RWKoJnTedygx4_muVf1MaQxSARO9NI3224osO7YVLLjOeV2JP-jNdUusNt5j8UXl6KTNZw9PHUN-LPLyJpD7BVddL4Xnn7WEyAATOzw'},
      {'title': 'برغر', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAF3giErMwPeI88MsP6djeDa0ydgofihJeHTVuLScBqj9sFRY6MLIZKPQtMIZQnvwGgOt529SG4inqSy_sIn6LbRMH5ch85hC0rGZ1G-28uOo8ItruyJkqqt0KpBrdqrd-Xzo3V23fqMBoJv-uH2ojsuIl2_p1YgM9qmlLaQIxIbrwiNKvD7oPtsi985QmWdsT8S5twPvfKsxmWoXC3M-RQBeXX6w7afGOaSJT5wL2uS9COUdu30k2UNNgx5-9R0Nb7qzabXMwq-7A'},
      {'title': 'حلويات', 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuCSHEtiE7wwv-zkcmi_WzYLIILVESLsbsCnFhoFvqKTo6_pJrOROvBWrj4qewkxJwPwKniPZgDLDLfWnEkFznl4CAhM1-mzaWU6LzEBTbhzAW3WMo9Utts_kAYB2Cbg_RH-6uvhDnm63fQXImcdHfZTQSKKBTYsNI4en2gLLHK0JjGwvlRfYwm0MXEiMMMTWwpCIoF0PZDAMKIGO_ApKfIeCvrtOnz2yCAYGMLiroYvUjCbstLt9ttasyo6_S4TYG6huHnRKWpCQL4'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: CachedNetworkImageProvider(categories[index]['img']!),
              fit: BoxFit.cover,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.7)],
              ),
            ),
            padding: const EdgeInsets.all(12),
            alignment: Alignment.bottomRight,
            child: Text(
              categories[index]['title']!,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRestaurantList(BuildContext context) {
    return Column(
      children: [
        _buildRestaurantCard(
          'مطعم القصبة العتيق',
          '250 DZD توصيل',
          'مأكولات تقليدية • كسكس • طاجين',
          '4.8',
          '30-45 دقيقة',
          '2.4 كم',
          'https://lh3.googleusercontent.com/aida-public/AB6AXuChotNpafQGnHEJ9h3O3raH-lJkdBGar68EIqU0Coa94L4W8Ad_q4stcDXxnYlnbWhNpUAyjk-uJR9x8np0If7_071M-FoMSF_kjfT4UiyEC2EUJcYRfOoXKofSRFpmbtQT1a7SNPBfQqR_OpGRYbAZncamlFYue-SHdPISQpGH4ExZJfQLmuGLcuJJtPIDjbaD3ZYrJX9wyFasC01yozJtLiEth8jCz9O0Tth9tfL0UJVPgIPdN3D91Em40k69yKOnMfWWKJIyMxM',
          context,
        ),
        const SizedBox(height: 24),
        _buildRestaurantCard(
          'بيف ماسترز',
          'مجاني',
          'برغر • وجبات سريعة • مقبلات',
          '4.5',
          '20-30 دقيقة',
          '1.8 كم',
          'https://lh3.googleusercontent.com/aida-public/AB6AXuAHsSkstUFO4A4AINYxkrk8Ky5esv-vB-yVO6CRE1B9DpkbA1Rfk86GbEr0IvN6fHWr1pQ_6-uxDHm2kzjKR8BuJ2mvZWqWX5_prDgCcJgUGeEY8-mJKNG9n_F0V7sd4LYHaSjCPzWCUJZ8JVsYySdZGM7z87HB5GMDWYWO2q5Pq8zGetixGJuE8luCdO8k3XXFcDp6Y6vQ6rDD36lPO-pELCmeUgoeGVIkA7ysS8-kT4pz4VxssyguKSFGI54RCS6Dd6ARlu9vVKA',
          context,
        ),
      ],
    );
  }

  Widget _buildRestaurantCard(
    String name,
    String delivery,
    String tags,
    String rating,
    String time,
    String distance,
    String img,
    BuildContext context,
  ) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RestaurantDetailScreen()),
      ),
      child: Container(
        decoration: const ShapeDecoration(
          color: AppColors.surfaceContainerLowest,
          shape: CraveCardShape(),
          shadows: [
            BoxShadow(
              color: Color(0x0A4D2124),
              blurRadius: 40,
              offset: Offset(0, 20),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Stack(
              children: [
                Hero(
                  tag: img,
                  child: CachedNetworkImage(
                    imageUrl: img,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(rating, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                        const SizedBox(width: 2),
                        const Icon(Icons.star, color: AppColors.primary, size: 12),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(delivery, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 12)),
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(tags, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildIconLabel(Icons.local_shipping_outlined, time),
                    const SizedBox(width: 16),
                    _buildIconLabel(Icons.location_on_outlined, distance),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

  Widget _buildIconLabel(IconData icon, String label) {
    return Row(
      children: [
        Text(label, style: const TextStyle(color: AppColors.onSurfaceVariant, fontSize: 11)),
        const SizedBox(width: 4),
        Icon(icon, color: AppColors.onSurfaceVariant, size: 14),
      ],
    );
  }
}
