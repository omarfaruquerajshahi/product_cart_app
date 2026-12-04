import 'package:flutter/material.dart';

import '../models/product.dart';

/// Local product list. No backend, API, Firebase or database is used.
const List<Product> kProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Earbuds',
    category: 'Electronics',
    price: 1500,
    icon: Icons.headphones,
    color: Color(0xFF2563EB),
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    category: 'Electronics',
    price: 2500,
    icon: Icons.watch,
    color: Color(0xFF7C3AED),
  ),
  Product(
    id: 'p3',
    name: 'Power Bank',
    category: 'Electronics',
    price: 1200,
    icon: Icons.battery_charging_full,
    color: Color(0xFF059669),
  ),
  Product(
    id: 'p4',
    name: 'Cotton T-Shirt',
    category: 'Fashion',
    price: 450,
    icon: Icons.checkroom,
    color: Color(0xFFDB2777),
  ),
  Product(
    id: 'p5',
    name: 'Running Sneakers',
    category: 'Fashion',
    price: 1800,
    icon: Icons.directions_run,
    color: Color(0xFFEA580C),
  ),
  Product(
    id: 'p6',
    name: 'Travel Backpack',
    category: 'Fashion',
    price: 950,
    icon: Icons.backpack,
    color: Color(0xFF0891B2),
  ),
  Product(
    id: 'p7',
    name: 'Coffee Mug',
    category: 'Home',
    price: 350,
    icon: Icons.coffee,
    color: Color(0xFF92400E),
  ),
  Product(
    id: 'p8',
    name: 'Desk Lamp',
    category: 'Home',
    price: 850,
    icon: Icons.lightbulb,
    color: Color(0xFFCA8A04),
  ),
];
