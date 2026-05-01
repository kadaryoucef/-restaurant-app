import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/cart_provider.dart';

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartNotifier = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: Text('checkout_title'.tr(), style: Theme.of(context).textTheme.titleLarge),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _buildMapSection(),
            const SizedBox(height: 24),
            _buildAddressSection(),
            const SizedBox(height: 32),
            _buildSectionTitle('order_summary'.tr()),
            const SizedBox(height: 16),
            _buildOrderItems(ref),
            const SizedBox(height: 32),
            _buildSectionTitle('payment_method'.tr()),
            const SizedBox(height: 16),
            _buildPaymentMethods(),
            const SizedBox(height: 32),
            _buildTotalsSection(cartNotifier),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildConfirmButton(context),
    );
  }

  Widget _buildMapSection() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: const DecorationImage(
          image: CachedNetworkImageProvider('https://lh3.googleusercontent.com/aida-public/AB6AXuDXLsQ3uoKIOytNwfw2xrIiJgPMSbr462_e3si--qQ5g4Pr64BFys8lzliYKNupSYobaUlFyJ-jHvaKr5WoFcU4RX0FSfdwJ09aZGyj6gZE42tHAdi0tEeO1MYXZ4lqUuwmuI6V5NC7E3ZFfu5WDxunnt_rHLsciqh_KfGL9ZsNbRyWDgjprKtbMaSV5duvnZ_gcc2fhWhRgsP1Fe_echRmbn3o2YHMtcwPJioLWjYPO-fP1PL9jlk_p7AagV3L_02ibhB8qit3Ht4'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 4)),
          child: const Icon(Icons.location_on, color: Colors.white, size: 32),
        ),
      ),
    );
  }

  Widget _buildAddressSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          TextButton(onPressed: () {}, child: Text('change'.tr(), style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text('المنزل', style: TextStyle(fontWeight: FontWeight.bold)),
              const Text('شارع ديدوش مراد، الجزائر الوسطى، الجزائر', style: TextStyle(color: AppColors.secondary, fontSize: 12)),
            ],
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
            child: const Icon(Icons.home, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18));
  }

  Widget _buildOrderItems(WidgetRef ref) {
    final cartItems = ref.watch(cartProvider);
    return Column(
      children: cartItems.items.map((item) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: const ShapeDecoration(color: Colors.white, shape: CraveCardShape()),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('x ${item.quantity}', style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
                Text('${item.basePrice} DZD', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ],
            ),
            const Spacer(),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(imageUrl: item.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
            ),
          ],
        ),
      )).toList(),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      children: [
        _buildPaymentOption('cash_on_delivery'.tr(), Icons.payments, true),
        const SizedBox(height: 12),
        _buildPaymentOption('بطاقة ذهبية / CIB', Icons.credit_card, false),
      ],
    );
  }

  Widget _buildPaymentOption(String label, IconData icon, bool isSelected) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: isSelected ? Border.all(color: AppColors.primary, width: 2) : null,
      ),
      child: Row(
        children: [
          Container(
            width: 24, height: 24,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: isSelected ? AppColors.primary : AppColors.outline, width: 2)),
            child: isSelected ? const Center(child: CircleAvatar(radius: 6, backgroundColor: AppColors.primary)) : null,
          ),
          const Spacer(),
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isSelected ? AppColors.onBackground : AppColors.secondary)),
          const SizedBox(width: 16),
          Icon(icon, color: isSelected ? AppColors.primary : AppColors.secondary),
        ],
      ),
    );
  }

  Widget _buildTotalsSection(CartNotifier notifier) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(color: AppColors.surfaceContainerHigh.withOpacity(0.4), borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          _buildTotalRow('subtotal'.tr(), '${notifier.subtotal} DZD'),
          const SizedBox(height: 8),
          _buildTotalRow('delivery'.tr(), '${notifier.deliveryFee} DZD'),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${notifier.total} DZD', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w900, fontSize: 24)),
              Text('total'.tr(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: AppColors.secondary)),
      ],
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const SizedBox(width: 8),
            const Text('تأكيد الطلب', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
