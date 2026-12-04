import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../screens/cart_screen.dart';

/// Cart icon in the AppBar. The count updates automatically via Consumer.
class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      // `child` is built once and reused — only the badge rebuilds.
      child: const Icon(Icons.shopping_cart_outlined),
      builder: (context, cart, child) {
        final count = cart.totalItems;
        return IconButton(
          tooltip: 'Open cart',
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const CartScreen()),
          ),
          icon: Badge(
            isLabelVisible: count > 0,
            label: Text('$count'),
            child: child,
          ),
        );
      },
    );
  }
}
