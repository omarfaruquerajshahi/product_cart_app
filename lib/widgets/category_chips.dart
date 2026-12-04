import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_filter_provider.dart';

/// BONUS: category filter whose selected state lives in ProductFilterProvider.
class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<ProductFilterProvider>();
    final categories = filter.categories;

    return SizedBox(
      height: 52,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Center(
            child: ChoiceChip(
              label: Text(category),
              selected: filter.selectedCategory == category,
              onSelected: (_) => context
                  .read<ProductFilterProvider>()
                  .selectCategory(category),
            ),
          );
        },
      ),
    );
  }
}
