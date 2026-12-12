import 'package:flutter/material.dart';

import '../state/cart_service.dart';

/// Sepet ikonu + üzerinde ürün adedi rozeti.
/// ListenableBuilder: CartService değişince sadece bu parça yeniden çizilir.
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: CartService.instance,
      builder: (context, child) {
        final int count = CartService.instance.totalCount;
        return IconButton(
          tooltip: 'Cart',
          onPressed: onPressed,
          icon: Badge(
            isLabelVisible: count > 0, // 0 ise rozet gizli
            label: Text('$count'),
            child: const Icon(Icons.shopping_bag_outlined),
          ),
        );
      },
    );
  }
}
