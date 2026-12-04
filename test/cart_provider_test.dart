import 'package:flutter_test/flutter_test.dart';
import 'package:product_cart_app/data/product_data.dart';
import 'package:product_cart_app/providers/cart_provider.dart';

void main() {
  group('CartProvider', () {
    late CartProvider cart;
    final earbuds = kProducts[0]; // ৳1500
    final mug = kProducts[6]; // ৳350

    setUp(() => cart = CartProvider());

    test('starts empty', () {
      expect(cart.isEmpty, isTrue);
      expect(cart.totalItems, 0);
      expect(cart.finalTotal, 0);
    });

    test('adding the same product twice increases quantity', () {
      cart.addToCart(earbuds);
      cart.addToCart(earbuds);
      expect(cart.items.length, 1);
      expect(cart.totalItems, 2);
      expect(cart.subtotal, 3000);
    });

    test('decrease removes item at quantity 1', () {
      cart.addToCart(mug);
      cart.decreaseQuantity(mug.id);
      expect(cart.isEmpty, isTrue);
    });

    test('no discount at exactly ৳2000 or below', () {
      cart.addToCart(earbuds); // 1500
      cart.addToCart(mug); // 1850
      expect(cart.isDiscountApplied, isFalse);
      expect(cart.finalTotal, 1850);
    });

    test('10% discount when subtotal is above ৳2000', () {
      cart.addToCart(earbuds);
      cart.addToCart(earbuds); // 3000
      expect(cart.isDiscountApplied, isTrue);
      expect(cart.discount, 300);
      expect(cart.finalTotal, 2700);
    });

    test('clearCart removes everything', () {
      cart.addToCart(earbuds);
      cart.addToCart(mug);
      cart.clearCart();
      expect(cart.isEmpty, isTrue);
      expect(cart.totalItems, 0);
    });
  });
}
