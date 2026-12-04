import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:product_cart_app/main.dart';

void main() {
  testWidgets('Add to Cart updates the AppBar badge', (tester) async {
    await tester.pumpWidget(const ProductCartApp());

    expect(find.text('ShopEase'), findsOneWidget);
    expect(find.byType(Badge), findsOneWidget);

    await tester.tap(find.text('Add to Cart').first);
    await tester.pump();

    expect(find.text('1'), findsOneWidget); // badge label
    expect(find.text('1 in cart'), findsOneWidget); // product card tag

    // Let the SnackBar timer finish so no timers are left pending.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });
}
