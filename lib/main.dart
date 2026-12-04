import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/product_data.dart';
import 'providers/cart_provider.dart';
import 'providers/product_filter_provider.dart';
import 'screens/product_list_screen.dart';

void main() {
  runApp(const ProductCartApp());
}

class ProductCartApp extends StatelessWidget {
  const ProductCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider makes both providers available to every screen.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductFilterProvider(kProducts)),
      ],
      child: MaterialApp(
        title: 'ShopEase',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
          scaffoldBackgroundColor: const Color(0xFFF6F7F9),
          appBarTheme: const AppBarTheme(centerTitle: false),
          cardTheme: CardThemeData(
            elevation: 0,
            color: Colors.white,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
          ),
        ),
        home: const ProductListScreen(),
      ),
    );
  }
}
