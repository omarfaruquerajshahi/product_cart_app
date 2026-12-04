import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../utils/currency.dart';

/// Total items, subtotal, discount, final total and the Clear Cart button.
class CartSummary extends StatelessWidget {
  const CartSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<CartProvider>(
      builder: (context, cart, _) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(18),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SummaryRow(label: 'Total items', value: '${cart.totalItems}'),
                  _SummaryRow(
                      label: 'Subtotal', value: formatTaka(cart.subtotal)),
                  _SummaryRow(
                    label: 'Discount (10%)',
                    value: cart.isDiscountApplied
                        ? '- ${formatTaka(cart.discount)}'
                        : formatTaka(0),
                    valueColor:
                        cart.isDiscountApplied ? Colors.green.shade700 : null,
                  ),
                  if (!cart.isDiscountApplied)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        children: [
                          Icon(Icons.local_offer_outlined,
                              size: 16, color: theme.colorScheme.primary),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Shop more than ${formatTaka(cart.amountNeededForDiscount)} extra to get 10% off',
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.primary),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Divider(height: 24),
                  _SummaryRow(
                    label: 'Final total',
                    value: formatTaka(cart.finalTotal),
                    isEmphasized: true,
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        context.read<CartProvider>().clearCart();
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Cart cleared'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                      },
                      icon: const Icon(Icons.delete_sweep_outlined),
                      label: const Text('Clear Cart'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.colorScheme.error,
                        side: BorderSide(color: theme.colorScheme.error),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isEmphasized;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isEmphasized = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = isEmphasized
        ? theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
        : theme.textTheme.bodyLarge;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(
            value,
            style: style?.copyWith(
              color: isEmphasized ? theme.colorScheme.primary : valueColor,
              fontWeight: isEmphasized ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
