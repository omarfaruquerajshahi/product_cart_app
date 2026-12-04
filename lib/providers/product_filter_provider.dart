import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// BONUS: manages search text and selected category with Provider.
class ProductFilterProvider extends ChangeNotifier {
  static const String allCategory = 'All';

  final List<Product> _allProducts;

  ProductFilterProvider(this._allProducts);

  String _query = '';
  String _selectedCategory = allCategory;

  String get query => _query;
  String get selectedCategory => _selectedCategory;

  bool get hasActiveFilter =>
      _query.isNotEmpty || _selectedCategory != allCategory;

  List<String> get categories => [
        allCategory,
        ..._allProducts.map((p) => p.category).toSet(),
      ];

  List<Product> get filteredProducts {
    final q = _query.trim().toLowerCase();
    return _allProducts.where((p) {
      final matchesCategory =
          _selectedCategory == allCategory || p.category == _selectedCategory;
      final matchesQuery = q.isEmpty || p.name.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  void updateQuery(String value) {
    if (value == _query) return;
    _query = value;
    notifyListeners();
  }

  void selectCategory(String category) {
    if (category == _selectedCategory) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void resetFilters() {
    _query = '';
    _selectedCategory = allCategory;
    notifyListeners();
  }
}
