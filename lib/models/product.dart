import 'package:flutter/material.dart';

/// A single product shown on the product list screen.
class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final IconData icon;
  final Color color;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
    required this.color,
  });
}
