import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';

class OrderHistoryScreen extends ConsumerWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mockOrders = [
      {
        'id': 'ORD-9824',
        'date': '2024-04-10',
        'status': 'تم التوصيل',
        'total': '2450.00',
        'restaurant': 'قصر الكسكسي العاصمي',
        'items': 'كسكسي ملكي (x2)، حميس (x1)'
      },
      {
        'id': 'ORD-7612',
        'date': '2024-04-05',
        'status': 'تم التوصيل',
        'total': '1850.00',
        'restaurant': 'كويك بايت',
        'items': 'برغر دجاج (x1)، بطاطا مقلية (x1)'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('my_orders'.tr(), style: Theme.of(context).textTheme.titleLarge),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: mockOrders.length,
        itemBuilder: (context, index) {
          final order = mockOrders[index];
          return _buildOrderCard(context, order);
        },
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, Map<String, String> order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
        shadows: [BoxShadow(color: Color(0x0A4D2124), blurRadius: 40, offset: Offset(0, 20))],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(order['status']!, style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
                Text('#${order['id']}', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.secondary)),
              ],
            ),
            const SizedBox(height: 16),
            Text(order['restaurant']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 4),
            Text(order['items']!, style: const TextStyle(color: AppColors.secondary, fontSize: 12), textAlign: TextAlign.right),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${order['total']} DZD', style: const TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary, fontSize: 18)),
                Text(order['date']!, style: const TextStyle(color: AppColors.secondary)),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    ),
                    child: Text('invoice'.tr(), style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
                    ),
                    child: Text('reorder'.tr(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
