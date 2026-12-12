import 'package:flutter/material.dart';

import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_service.dart';
import '../theme/app_theme.dart';
import '../widgets/back_app_bar.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Kendi içinde değişen bir şey yok, o yüzden StatelessWidget.
class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Route Arguments: önceki sayfanın gönderdiği veriyi al
    final Object? args = ModalRoute.of(context)?.settings.arguments;

    // Güvenlik: argüman Product değilse hata ekranı göster (uygulama çökmesin)
    if (args is! Product) {
      return const Scaffold(
        appBar: BackAppBar(),
        body: Center(child: Text('Product not found.')),
      );
    }
    final Product product = args;

    return Scaffold(
      appBar: BackAppBar(
        actions: [
          CartIconButton(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'product-image-${product.id}',
              child: SizedBox(
                width: double.infinity,
                height: 300,
                child: ProductImage(url: product.image, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.brand ?? product.categoryLabel,
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 20,
                      ),
                      const SizedBox(width: 4),
                      Text(product.rating.toStringAsFixed(1)),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const _SectionTitle('Description'),
                  Text(
                    product.description,
                    style: const TextStyle(height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  const _SectionTitle('Specifications'),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _SpecBox(label: 'CATEGORY', value: product.categoryLabel),
                      _SpecBox(label: 'BRAND', value: product.brand ?? '-'),
                      _SpecBox(label: 'STOCK', value: '${product.stock} pcs'),
                      _SpecBox(
                        label: 'RATING',
                        value: '${product.rating.toStringAsFixed(1)} / 5',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Alt sabit çubuk: fiyat + sepete ekle butonu
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Price', style: TextStyle(color: AppTheme.muted)),
                  Text(
                    product.formattedPrice,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Expanded(
                child: ElevatedButton.icon(
                  style: AppTheme.primaryButton,
                  icon: const Icon(Icons.shopping_bag_outlined),
                  label: const Text('Add to Cart'),
                  onPressed: () {
                    // Basit state güncelleme: sepet değişir, rozet otomatik yenilenir
                    CartService.instance.add(product);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        const SnackBar(
                          content: Text('Added to cart'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Description", "Specifications" gibi bölüm başlıkları.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// Specifications bölümündeki küçük kutu.
class _SpecBox extends StatelessWidget {
  const _SpecBox({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 10, color: AppTheme.muted),
          ),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
