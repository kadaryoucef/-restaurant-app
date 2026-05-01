import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/cart_provider.dart';
import '../widgets/cart_animation_overlay.dart';
import '../widgets/meal_options_sheet.dart';

class RestaurantDetailScreen extends ConsumerWidget {
  const RestaurantDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCategoryTabs(context),
                  const SizedBox(height: 32),
                  _buildSectionHeader(context, 'main_dishes'.tr(), '8 items'),
                  const SizedBox(height: 24),
                  _buildMenuGrid(ref),
                  const SizedBox(height: 48),
                  _buildSectionHeader(context, 'desserts'.tr(), 'Desserts'),
                  const SizedBox(height: 24),
                  _buildDessertsBento(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 400,
      pinned: true,
      backgroundColor: AppColors.primary,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            Hero(
              tag: 'https://lh3.googleusercontent.com/aida-public/AB6AXuChotNpafQGnHEJ9h3O3raH-lJkdBGar68EIqU0Coa94L4W8Ad_q4stcDXxnYlnbWhNpUAyjk-uJR9x8np0If7_071M-FoMSF_kjfT4UiyEC2EUJcYRfOoXKofSRFpmbtQT1a7SNPBfQqR_OpGRYbAZncamlFYue-SHdPISQpGH4ExZJfQLmuGLcuJJtPIDjbaD3ZYrJX9wyFasC01yozJtLiEth8jCz9O0Tth9tfL0UJVPgIPdN3D91Em40k69yKOnMfWWKJIyMxM',
              child: CachedNetworkImage(
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCk-xtmNhVjftGgLZl_OLd0qzxgLSkYUca8e5mFz2XnK3-EORYgkgA8RzBrbs-q2hNF3KFpmDMukcHOCOmxjMKuD864KjPeILNeL5mBDLYulGC9XPaAtx1LEoJo43EPgNyE_otDwNE4EMI0xD9lwQ40fZLKBVHvoDkzoZWupaXC87uSXvJkcQpaQ5DL5HmwlnI2B_lQ-FVjASaoq3XFCwS52N2kAm_l9Zk02oFz2ylzkFVe8JLgYH3G176ERoXXIZaBtozSam5UCu4',
                fit: BoxFit.cover,
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, AppColors.onBackground.withOpacity(0.9)],
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              right: 24,
              left: 24,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(100)),
                    child: const Text('الأكثر مبيعاً', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'قصر الكسكسي العاصمي',
                    style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900),
                  ),
                  const Text(
                    'تجربة أصيلة تنقلك إلى قلب القصبة العتيقة',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryTabs(BuildContext context) {
    final categories = ['Plat Principal', 'Desserts', 'Boissons', 'المقبلات'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      reverse: true,
      child: Row(
        children: categories.map((cat) {
          final isFirst = cat == 'Plat Principal';
          return Container(
            margin: const EdgeInsets.only(left: 12),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: isFirst ? AppColors.primary : AppColors.surfaceContainerLow,
                foregroundColor: isFirst ? Colors.white : AppColors.secondary,
                elevation: isFirst ? 4 : 0,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Text(cat, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(subtitle, style: const TextStyle(color: AppColors.secondary)),
        Container(
          padding: const EdgeInsets.only(right: 12),
          decoration: const BoxDecoration(border: Border(right: BorderSide(color: AppColors.primary, width: 4))),
          child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
        ),
      ],
    );
  }

  Widget _buildMenuGrid(WidgetRef ref) {
    final items = [
      {'id': '1', 'name': 'كسكسي ملكي بالتمر', 'price': 1200.0, 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAreztglAuM1CzIvTpCjIKb_p0x-hiKqvackRI3GyaiOHun3V7V5LvbwllHTjSe-OGOdGuAyahQk0fIK3ivYOBXxqE9K--OQupTpSFxnxphfbiyC-wDn0PF6H2wS0xoBXDlrOgmCFlm3fz78DZ52yDs8x5mE6mCxnZ70LGGI8qSFcWyonWB6_-_g9wN9NoafCj_e7mQVtbtAuWFZWwMadNIPKYc6-Nr7vM3vJMbzgpFVMAZBHUjnbnZC-8ER_X7uoLIp39Mzyzl43w'},
      {'id': '2', 'name': 'طاجين زيتون عاصمي', 'price': 1850.0, 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAX57afYInv0_mFmM6UoLRl1OugNn_jLDZ_BRzdZyiN8sdr8x3kfc5lHi7TrYMb0_xnuyBWDr-kUo3Ffgv7aegjEf2U5kAyA0a-LlAqDG6oxD9-0N4g7ntZY6uttOjqg-RPpZ5ru_B9B9XnaHDAuSgoU-_Y_3Zj2dCfifAlUYuwe-bmzL26kd8kVv1mXKhYaM9JSbHBdNGpbXqQ8uOMwTBTxj3oNVHqL6AV1GYfGJeunfqKle-gaxW6EwOAji292eXNKx2y8-sfRYc'},
      {'id': '3', 'name': 'شطيطحة دجاج حارة', 'price': 950.0, 'img': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDlYOsqpotMv1MJ5qIPxGbjIaA4Y79q_YsQFF9UMQPFXZ5GLbthXje1csrpcgA94r6k38yuSbT6kIHyPEpjcMxGdWldGUgEp07EC1cUGeOmf9-7lwCh4uPQdNfv97zPV3zP4GLlqgbW7efaJd_v3CsP62LLznRQS13WokTD0CAra7qvtK0CHYbYF3J2ZZPq39ZEGa6QkVQ9rqA4TcDai_jQPnEX_tQHoDnZcKNjO2OtMQaZA8XL9YbJ0hMnkm4Z8qn_69LEvZe3rno'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisExtent: 320,
        mainAxisSpacing: 32,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          decoration: const ShapeDecoration(color: Colors.white, shape: CraveCardShape(), shadows: [BoxShadow(color: Color(0x0A4D2124), blurRadius: 60, offset: Offset(0, 40))]),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(topRight: Radius.circular(40), bottomLeft: Radius.circular(40), topLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
                      child: CachedNetworkImage(imageUrl: item['img'] as String, width: double.infinity, fit: BoxFit.cover),
                    ),
                    Positioned(
                      bottom: 12,
                      left: 12,
                      child: Builder(
                        builder: (context) {
                          return FloatingActionButton.small(
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (context) => MealOptionsSheet(
                                  item: item,
                                  onAdd: (cartItem) {
                                    ref.read(cartProvider.notifier).addItem(cartItem);
                                    
                                    final renderBox = context.findRenderObject() as RenderBox;
                                    final offset = renderBox.localToGlobal(Offset.zero);
                                    CartAnimationOverlay.of(context)?.playAnimation(offset);
                                    
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item['name']} added to cart')));
                                  },
                                ),
                              );
                            },
                            backgroundColor: AppColors.primary,
                            child: const Icon(Icons.add, color: Colors.white),
                          );
                        }
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Text('${item['price']} DZD', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 18)),
                   Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
              const SizedBox(height: 8),
              const Text('كسكسي مفتول يدوياً يقدم مع سبع خضروات موسمية وقطع لحم الغنم الطرية.', textAlign: TextAlign.right, style: TextStyle(color: AppColors.secondary, fontSize: 12)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDessertsBento() {
    return Column(
      children: [
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), image: const DecorationImage(image: CachedNetworkImageProvider('https://lh3.googleusercontent.com/aida-public/AB6AXuC8PmuSjP5tdhcDwh2ql3osrGH3jMBL4lPyDij55cgybBsABqxn5s9Lj9A2CPJKXYLfnC3631zeea2tpgLoeHR1tbtwyVObOiR80zl9-fmRR_mki5WYw8nl-O0iXehWb4CHdoUlmHTvZtRqYSxU-FRHyXEm9tGpYnotWM70t89ih2F3YB3JKmjCNJ9MHrKMu7jIcWt_xbA550xiZsDgXedBNWnIPJ-IrxTfCiyqjsY0_0d2_-3zG75mvRw6b2IYqtslQlIjvo9P3J8'), fit: BoxFit.cover)),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.8)])),
            padding: const EdgeInsets.all(24),
            alignment: Alignment.bottomRight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text('قلب اللوز العتيق', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 24)),
                 Text('450 DZD', style: TextStyle(color: AppColors.primaryContainer, fontWeight: FontWeight.w900, fontSize: 18)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
