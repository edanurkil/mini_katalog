import '../utils/format.dart';

/// Bir ürünü temsil eden model sınıfı.
/// JSON (Map) <-> Dart nesnesi dönüşümü fromJson / toJson ile yapılır.
class Product {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int stock;

  /// Null Safety örneği: Bazı ürünlerin markası yok, o yüzden "String?" (null olabilir).
  final String? brand;

  final String thumbnail; // Liste ekranındaki küçük görsel
  final String image; // Detay ekranındaki büyük görsel

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    this.brand,
    required this.thumbnail,
    required this.image,
  });

  /// JSON'dan (Map) Product nesnesi üretir.
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      // JSON'da 10 gibi tam sayı da gelebilir; num -> double güvenli dönüşüm.
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'] as int,
      brand: json['brand'] as String?, // Yoksa null olur
      thumbnail: json['thumbnail'] as String,
      image: json['image'] as String,
    );
  }

  /// Product nesnesini tekrar JSON'a (Map) çevirir.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'brand': brand,
      'thumbnail': thumbnail,
      'image': image,
    };
  }

  /// "beauty" -> "Beauty"
  static String labelFor(String category) {
    if (category.isEmpty) return category;
    return category[0].toUpperCase() + category.substring(1);
  }

  String get categoryLabel => labelFor(category);

  String get formattedPrice => formatPrice(price);

  // Aynı id'ye sahip iki ürün aynı üründür (sepette kontrol için işe yarar).
  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
