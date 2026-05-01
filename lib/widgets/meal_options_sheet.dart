import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/providers/cart_provider.dart';

class MealOptionsSheet extends StatefulWidget {
  final Map<String, dynamic> item;
  final Function(CartItem) onAdd;

  const MealOptionsSheet({super.key, required this.item, required this.onAdd});

  @override
  State<MealOptionsSheet> createState() => _MealOptionsSheetState();
}

class _MealOptionsSheetState extends State<MealOptionsSheet> {
  String? _selectedSize = 'Medium';
  final List<MealOption> _selectedExtras = [];

  final List<String> _sizes = ['Small', 'Medium', 'Large'];
  final List<MealOption> _extras = [
    MealOption(name: 'حبنة إضافية (Extra Cheese)', extraPrice: 150),
    MealOption(name: 'صوص حار (Spicy Sauce)', extraPrice: 50),
    MealOption(name: 'زيتون (Olives)', extraPrice: 80),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: 24),
          Text(widget.item['name'] as String, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          
          // Size Selection
          const Text('اختر الحجم (Size)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: _sizes.map((size) {
              final isSelected = _selectedSize == size;
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: ChoiceChip(
                  label: Text(size),
                  selected: isSelected,
                  onSelected: (v) => setState(() => _selectedSize = size),
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(color: isSelected ? Colors.white : AppColors.onBackground),
                ),
              );
            }).toList(),
          ),
          
          const Divider(height: 32),
          
          // Extras Selection
          const Text('الإضافات (Extras)', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ..._extras.map((extra) {
            final isSelected = _selectedExtras.contains(extra);
            return CheckboxListDelegate(
              title: extra.name,
              price: '+${extra.extraPrice} DZD',
              isSelected: isSelected,
              onTap: () {
                setState(() {
                  if (isSelected) {
                    _selectedExtras.remove(extra);
                  } else {
                    _selectedExtras.add(extra);
                  }
                });
              },
            );
          }),
          
          const Spacer(),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final cartItem = CartItem(
                  id: widget.item['id'] as String,
                  name: widget.item['name'] as String,
                  imageUrl: widget.item['img'] as String,
                  basePrice: widget.item['price'] as double,
                  selectedSize: _selectedSize,
                  selectedExtras: List.from(_selectedExtras),
                );
                widget.onAdd(cartItem);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
              ),
              child: Text('إضافة للسلة', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
            ),
          ),
        ],
      ),
    );
  }
}

class CheckboxListDelegate extends StatelessWidget {
  final String title;
  final String price;
  final bool isSelected;
  final VoidCallback onTap;

  const CheckboxListDelegate({
    super.key,
    required this.title,
    required this.price,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Text(price, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
            const Spacer(),
            Text(title),
            const SizedBox(width: 12),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: isSelected ? AppColors.primary : Colors.grey),
              ),
              child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
            ),
          ],
        ),
      ),
    );
  }
}
