import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_filter_provider.dart';
import '../widgets/cart_badge_button.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';

/// StatefulWidget only to own the TextEditingController.
/// No setState() is used — all state lives in providers.
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _resetFilters() {
    _searchController.clear();
    context.read<ProductFilterProvider>().resetFilters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ShopEase',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [CartBadgeButton(), SizedBox(width: 8)],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: _buildSearchField(),
          ),
          const CategoryChips(),
          Expanded(child: _buildProductGrid()),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    // select() rebuilds only when "query is empty or not" changes.
    final hasQuery =
        context.select<ProductFilterProvider, bool>((f) => f.query.isNotEmpty);

    return TextField(
      controller: _searchController,
      onChanged: (value) =>
          context.read<ProductFilterProvider>().updateQuery(value),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search products...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: hasQuery
            ? IconButton(
                tooltip: 'Clear search',
                icon: const Icon(Icons.close),
                onPressed: () {
                  _searchController.clear();
                  context.read<ProductFilterProvider>().updateQuery('');
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
    );
  }

  Widget _buildProductGrid() {
    return Consumer<ProductFilterProvider>(
      builder: (context, filter, _) {
        final products = filter.filteredProducts;

        if (products.isEmpty) {
          return _NoResults(onReset: _resetFilters);
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 220,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.66,
          ),
          itemCount: products.length,
          itemBuilder: (_, index) => ProductCard(product: products[index]),
        );
      },
    );
  }
}

class _NoResults extends StatelessWidget {
  final VoidCallback onReset;

  const _NoResults({required this.onReset});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: 12),
            Text('No products found', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Try a different keyword or category.',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.outline),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: onReset,
              child: const Text('Clear filters'),
            ),
          ],
        ),
      ),
    );
  }
}
