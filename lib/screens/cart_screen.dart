import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cartItems = cartState.items;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: Text('cart'.tr(), style: Theme.of(context).textTheme.titleLarge),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDeliveryToggle(context, ref, cartState.deliveryType),
            const SizedBox(height: 32),
            Text('order_summary'.tr(), style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            if (cartItems.isEmpty)
              _buildEmptyCart(context)
            else
              Column(
                children: [
                  ...cartItems.map((item) => _buildCartItem(context, ref, item)),
                  const SizedBox(height: 24),
                  _buildCouponInput(ref),
                  const SizedBox(height: 24),
                  _buildSchedulingToggle(context),
                  const SizedBox(height: 32),
                  _buildSummaryCard(context, ref),
                ],
              ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: cartItems.isEmpty ? null : _buildCheckoutButton(context, ref),
    );
  }

  Widget _buildDeliveryToggle(BuildContext context, WidgetRef ref, DeliveryType currentType) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          _toggleBtn(context, ref, 'Pickup', DeliveryType.pickup, currentType == DeliveryType.pickup),
          _toggleBtn(context, ref, 'Delivery', DeliveryType.delivery, currentType == DeliveryType.delivery),
        ],
      ),
    );
  }

  Widget _toggleBtn(BuildContext context, WidgetRef ref, String label, DeliveryType type, bool isActive) {
    return Expanded(
      child: GestureDetector(
        onTap: () => ref.read(cartProvider.notifier).setDeliveryType(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.white : AppColors.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Icon(Icons.shopping_cart_outlined, size: 80, color: AppColors.secondary),
          const SizedBox(height: 16),
          const Text('Your cart is empty', style: TextStyle(color: AppColors.secondary)),
        ],
      ),
    );
  }

  Widget _buildCartItem(BuildContext context, WidgetRef ref, CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
        shadows: [
          BoxShadow(
            color: Color(0x0A4D2124),
            blurRadius: 40,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: CachedNetworkImage(
              imageUrl: item.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.secondary, size: 20),
                      onPressed: () => ref.read(cartProvider.notifier).removeItem(item.id),
                    ),
                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ],
                ),
                if (item.selectedSize != null)
                  Text('Size: ${item.selectedSize}', style: const TextStyle(fontSize: 12, color: AppColors.secondary)),
                if (item.selectedExtras.isNotEmpty)
                  Text('Extras: ${item.selectedExtras.map((e) => e.name).join(", ")}', 
                    style: const TextStyle(fontSize: 11, color: AppColors.secondary),
                    maxLines: 1, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(item.totalPrice.toString() + ' DZD', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Row(
                        children: [
                          _buildQuantityBtn(Icons.remove, () => ref.read(cartProvider.notifier).updateQuantity(item.id, item.quantity - 1), isPrimary: false),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(item.quantity.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          _buildQuantityBtn(Icons.add, () => ref.read(cartProvider.notifier).updateQuantity(item.id, item.quantity + 1), isPrimary: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityBtn(IconData icon, VoidCallback onTap, {required bool isPrimary}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
          ],
        ),
        child: Icon(icon, size: 16, color: isPrimary ? Colors.white : AppColors.primary),
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context, WidgetRef ref) {
    final cartNotifier = ref.read(cartProvider.notifier);
    final meetsMin = cartNotifier.meetsMinOrder;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _buildSummaryRow('subtotal'.tr(), '${cartNotifier.subtotal} DZD'),
          const SizedBox(height: 8),
          _buildSummaryRow('delivery'.tr(), '${cartNotifier.deliveryFee} DZD'),
          if (!meetsMin)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text('الحد الأدنى للطلب هو ${cartNotifier.minOrder} DZD', 
                style: const TextStyle(color: AppColors.error, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${cartNotifier.total} DZD', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 24, color: AppColors.primary)),
                Text('total'.tr(), style: Theme.of(context).textTheme.titleLarge),
              ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: AppColors.secondary)),
      ],
    );
  }

  Widget _buildCouponInput(WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final controller = TextEditingController(text: cartState.couponCode);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const ShapeDecoration(
        color: Colors.white,
        shape: CraveCardShape(),
      ),
      child: TextField(
        controller: controller,
        textAlign: TextAlign.right,
        decoration: InputDecoration(
          hintText: 'أدخل كود الخصم (جرب DZ50)',
          border: InputBorder.none,
          suffixIcon: TextButton(
            onPressed: () => ref.read(cartProvider.notifier).applyCoupon(controller.text),
            child: const Text('تطبيق', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
          ),
        ),
      ),
    );
  }

  Widget _buildSchedulingToggle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const ShapeDecoration(color: Colors.white, shape: CraveCardShape()),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.access_time, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text('الآن', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          const Text('وقت التوصيل', style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton(BuildContext context, WidgetRef ref) {
    final cartNotifier = ref.read(cartProvider.notifier);
    final meetsMin = cartNotifier.meetsMinOrder;

    return Container(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      color: Colors.transparent,
      child: ElevatedButton(
        onPressed: meetsMin ? () {} : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: Colors.grey[300],
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.shopping_cart_checkout, color: Colors.white),
            const SizedBox(width: 8),
            Text('checkout'.tr(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
