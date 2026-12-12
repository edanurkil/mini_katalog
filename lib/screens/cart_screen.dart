import 'package:flutter/material.dart';

import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_service.dart';
import '../theme/app_theme.dart';
import '../utils/format.dart';
import '../widgets/back_app_bar.dart';
import '../widgets/product_image.dart';

/// Sepet sayfası. Sepet her değiştiğinde ListenableBuilder ekranı yeniler.
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Future<void> _checkout(BuildContext context) async {
    final double total = CartService.instance.totalPrice;

    // Dialog kapanana kadar bekle
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Order received'),
          content: Text(
            'Your order total is ${formatPrice(total)}.\n\n'
            'This is a simulation, no real payment was made.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );

    CartService.instance.clear();
    // await'ten sonra sayfa hâlâ ekranda mı diye kontrol et
    if (context.mounted) {
      Navigator.pop(context); // Sepetten çık, ana sayfaya dön
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackAppBar(title: 'Cart'),
      body: ListenableBuilder(
        listenable: CartService.instance,
        builder: (context, child) {
          final CartService cart = CartService.instance;
          return Column(
            children: [
              Expanded(
                child: cart.isEmpty
                    ? const _EmptyCart()
                    : _CartList(items: cart.items),
              ),
              _CartSummary(cart: cart, onCheckout: () => _checkout(context)),
            ],
          );
        },
      ),
    );
  }
}

/// Sepet boşken görünen ekran.
class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.shopping_cart_outlined, size: 64, color: AppTheme.muted),
          SizedBox(height: 12),
          Text(
            'Your cart is empty',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text(
            'Add items to start shopping',
            style: TextStyle(color: AppTheme.muted),
          ),
        ],
      ),
    );
  }
}

/// Sepetteki ürünlerin listesi: ListView.builder benzeri + ListTile
class _CartList extends StatelessWidget {
  const _CartList({required this.items});

  final List<CartItem> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final CartItem item = items[index];
        final Product product = item.product;

        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 4,
          ),
          // Sepetteki ürüne basınca detaya git (route arguments)
          onTap: () => Navigator.pushNamed(
            context,
            AppRoutes.detail,
            arguments: product,
          ),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 56,
              height: 56,
              child: ProductImage(url: product.thumbnail),
            ),
          ),
          title: Text(
            product.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          subtitle: Text('${product.formattedPrice} x ${item.quantity}'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: 'Decrease',
                icon: const Icon(Icons.remove_circle_outline),
                onPressed: () => CartService.instance.decrease(product),
              ),
              Text(
                '${item.quantity}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              IconButton(
                tooltip: 'Increase',
                icon: const Icon(Icons.add_circle_outline),
                onPressed: () => CartService.instance.add(product),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Alttaki bilgi kutusu, toplam tutar ve Checkout butonu.
class _CartSummary extends StatelessWidget {
  const _CartSummary({required this.cart, required this.onCheckout});

  final CartService cart;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppTheme.border)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, size: 18, color: AppTheme.muted),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Demo data. No real payment is made.',
                      style: TextStyle(fontSize: 12, color: AppTheme.muted),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total (${cart.totalCount} items)'),
                Text(
                  formatPrice(cart.totalPrice),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              style: AppTheme.primaryButton,
              // onPressed: null  => buton pasif (sepet boşken)
              onPressed: cart.isEmpty ? null : onCheckout,
              child: const Text('Checkout'),
            ),
          ],
        ),
      ),
    );
  }
}
