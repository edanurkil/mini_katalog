import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Sepetteki tek bir satır: ürün + adet.
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}

/// Sepetin tamamı. ChangeNotifier: değişince notifyListeners() ile ekrana haber verir.
class CartService extends ChangeNotifier {
  // Singleton: uygulamada tek bir sepet olsun.
  CartService._();
  static final CartService instance = CartService._();

  final List<CartItem> _items = [];

  /// Dışarıya değiştirilemez kopya veriyoruz (yanlışlıkla listeyi bozmasınlar).
  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get totalCount => _items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.fold<double>(0, (sum, item) => sum + item.total);

  /// Ürünü sepete ekler; zaten varsa adedini artırır.
  void add(Product product) {
    final int index = _items.indexWhere((i) => i.product == product);
    if (index == -1) {
      _items.add(CartItem(product: product));
    } else {
      _items[index].quantity++;
    }
    notifyListeners(); // Ekranlar yenilensin
  }

  /// Adedi 1 azaltır; 1'deyse ürünü sepetten çıkarır.
  void decrease(Product product) {
    final int index = _items.indexWhere((i) => i.product == product);
    if (index == -1) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  /// Sepeti boşaltır.
  void clear() {
    _items.clear();
    notifyListeners();
  }
}
