import 'package:flutter/material.dart';

import 'routes/app_routes.dart';
import 'screens/cart_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_detail_screen.dart';
import 'theme/app_theme.dart';

/// Uygulamanın başladığı yer.
void main() {
  runApp(const MiniKatalogApp());
}

/// Kök widget. Değişmediği için StatelessWidget.
class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false, // Sağ üstteki "DEBUG" bandını gizle
      theme: AppTheme.light,
      initialRoute: AppRoutes.home, // İlk açılan sayfa
      // Named Routes: sayfa adı -> sayfa
      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.detail: (context) => const ProductDetailScreen(),
        AppRoutes.cart: (context) => const CartScreen(),
      },
    );
  }
}
