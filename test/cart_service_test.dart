import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart_service.dart';

void main() {
  const product = Product(
    id: 1,
    title: 'Test Product',
    description: 'desc',
    category: 'beauty',
    price: 10.0,
    rating: 4.0,
    stock: 5,
    thumbnail: 'thumb',
    image: 'image',
  );

  setUp(() => CartService.instance.clear());

  test('aynı ürün iki kez eklenince adet artar', () {
    CartService.instance.add(product);
    CartService.instance.add(product);

    expect(CartService.instance.items.length, 1);
    expect(CartService.instance.totalCount, 2);
    expect(CartService.instance.totalPrice, 20.0);
  });

  test('decrease adedi azaltır, 1 iken ürünü siler', () {
    CartService.instance.add(product);
    CartService.instance.add(product);

    CartService.instance.decrease(product);
    expect(CartService.instance.totalCount, 1);

    CartService.instance.decrease(product);
    expect(CartService.instance.isEmpty, true);
  });

  test('fromJson ve toJson tutarlı çalışır', () {
    final Product p = Product.fromJson({
      'id': 16,
      'title': 'Apple',
      'description': 'Fresh',
      'category': 'groceries',
      'price': 2, // tam sayı gelse bile double olmalı
      'rating': 4.5,
      'stock': 8,
      'thumbnail': 't',
      'image': 'i',
    });

    expect(p.price, 2.0);
    expect(p.brand, isNull); // brand yok -> null
    expect(p.toJson()['title'], 'Apple');
  });
}
