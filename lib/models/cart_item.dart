import 'product.dart';

/// A product inside the cart together with its quantity.
/// Immutable: the provider replaces it with [copyWith] when quantity changes.
class CartItem {
  final Product product;
  final int quantity;

  const CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}
