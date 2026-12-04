import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

/// Holds all cart state. Widgets never call setState() for cart data;
/// they listen to this ChangeNotifier through Provider instead.
class CartProvider extends ChangeNotifier {
  static const double discountThreshold = 2000;
  static const double discountRate = 0.10;

  // Keyed by product id so the same product is never added twice.
  final Map<String, CartItem> _items = {};

  // ---------- Getters ----------

  List<CartItem> get items => List.unmodifiable(_items.values);

  bool get isEmpty => _items.isEmpty;

  /// Sum of all quantities (shown in the AppBar badge).
  int get totalItems =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  /// 10% discount only when subtotal is ABOVE ৳2000.
  bool get isDiscountApplied => subtotal > discountThreshold;

  double get discount => isDiscountApplied ? subtotal * discountRate : 0;

  double get finalTotal => subtotal - discount;

  /// How much more the user has to spend to cross the discount threshold.
  double get amountNeededForDiscount =>
      isDiscountApplied ? 0 : discountThreshold - subtotal;

  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  // ---------- Actions ----------

  void addToCart(Product product) {
    final existing = _items[product.id];
    _items[product.id] = existing == null
        ? CartItem(product: product)
        : existing.copyWith(quantity: existing.quantity + 1);
    notifyListeners();
  }

  void increaseQuantity(String productId) {
    final item = _items[productId];
    if (item == null) return;
    _items[productId] = item.copyWith(quantity: item.quantity + 1);
    notifyListeners();
  }

  /// Decreases quantity; removes the item when quantity would drop to 0.
  void decreaseQuantity(String productId) {
    final item = _items[productId];
    if (item == null) return;
    if (item.quantity > 1) {
      _items[productId] = item.copyWith(quantity: item.quantity - 1);
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    if (_items.remove(productId) != null) notifyListeners();
  }

  void clearCart() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
