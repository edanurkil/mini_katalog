import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürünleri "kaynaktan" okuyan sınıf.
/// Şimdilik kaynak: assets/data/products.json (simülasyon).
/// İleride gerçek API'ye geçilirse sadece bu dosya değişir.
class ProductRepository {
  static const String _path = 'assets/data/products.json';

  Future<List<Product>> loadProducts() async {
    // Gerçek bir ağ isteğini taklit etmek için kısa bir bekleme (yükleniyor göstergesi görünsün).
    await Future.delayed(const Duration(milliseconds: 600));

    // 1) Dosyayı düz metin olarak oku
    final String raw = await rootBundle.loadString(_path);

    // 2) Metni Map'e çevir (JSON decode)
    final Map<String, dynamic> decoded =
        jsonDecode(raw) as Map<String, dynamic>;

    // 3) "products" listesini al ve her elemanı Product nesnesine çevir
    final List<dynamic> items = decoded['products'] as List<dynamic>;
    return items
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
