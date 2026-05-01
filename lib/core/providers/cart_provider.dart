import 'package:flutter_riverpod/flutter_riverpod.dart';

enum DeliveryType { delivery, pickup }

class MealOption {
  final String name;
  final double extraPrice;

  MealOption({required this.name, required this.extraPrice});
}

class CartItem {
  final String id;
  final String name;
  final String imageUrl;
  final double basePrice;
  final int quantity;
  final String? selectedSize;
  final List<MealOption> selectedExtras;

  CartItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.basePrice,
    this.quantity = 1,
    this.selectedSize,
    this.selectedExtras = const [],
  });

  double get totalPrice {
    double extrasPrice = selectedExtras.fold(0, (sum, item) => sum + item.extraPrice);
    return (basePrice + extrasPrice) * quantity;
  }

  CartItem copyWith({
    int? quantity,
    String? selectedSize,
    List<MealOption>? selectedExtras,
  }) {
    return CartItem(
      id: id,
      name: name,
      imageUrl: imageUrl,
      basePrice: basePrice,
      quantity: quantity ?? this.quantity,
      selectedSize: selectedSize ?? this.selectedSize,
      selectedExtras: selectedExtras ?? this.selectedExtras,
    );
  }
}

class CartState {
  final List<CartItem> items;
  final DeliveryType deliveryType;
  final String? couponCode;
  final double discount;

  CartState({
    this.items = const [],
    this.deliveryType = DeliveryType.delivery,
    this.couponCode,
    this.discount = 0.0,
  });

  CartState copyWith({
    List<CartItem>? items,
    DeliveryType? deliveryType,
    String? couponCode,
    double? discount,
  }) {
    return CartState(
      items: items ?? this.items,
      deliveryType: deliveryType ?? this.deliveryType,
      couponCode: couponCode ?? this.couponCode,
      discount: discount ?? this.discount,
    );
  }
}

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() {
    return CartState();
  }

  void addItem(CartItem item) {
    // Check if item with same options already exists
    final existingIndex = state.items.indexWhere((i) => 
      i.id == item.id && 
      i.selectedSize == item.selectedSize && 
      i.selectedExtras.length == item.selectedExtras.length);
      
    if (existingIndex != -1) {
      state = state.copyWith(items: [
        for (int i = 0; i < state.items.length; i++)
          if (i == existingIndex)
            state.items[i].copyWith(quantity: state.items[i].quantity + 1)
          else
            state.items[i]
      ]);
    } else {
      state = state.copyWith(items: [...state.items, item]);
    }
  }

  void removeItem(String id) {
    state = state.copyWith(items: state.items.where((i) => i.id != id).toList());
  }

  void updateQuantity(String id, int quantity) {
    if (quantity <= 0) {
      removeItem(id);
      return;
    }
    state = state.copyWith(items: [
      for (final item in state.items)
        if (item.id == id) item.copyWith(quantity: quantity) else item
    ]);
  }

  void setDeliveryType(DeliveryType type) {
    state = state.copyWith(deliveryType: type);
  }

  void applyCoupon(String code) {
    if (code == "DZ50") {
      state = state.copyWith(couponCode: code, discount: 0.5); // 50% discount
    }
  }

  double get subtotal => state.items.fold(0, (sum, item) => sum + item.totalPrice);
  double get deliveryFee => state.deliveryType == DeliveryType.pickup ? 0.0 : 300.0;
  double get minOrder => 1000.0;
  bool get meetsMinOrder => subtotal >= minOrder;
  
  double get total {
    double afterDiscount = subtotal * (1 - state.discount);
    return afterDiscount + deliveryFee;
  }
}

final cartProvider = NotifierProvider<CartNotifier, CartState>(() {
  return CartNotifier();
});
