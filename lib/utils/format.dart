/// Fiyatı "$9.99" biçiminde yazar. Uygulamanın her yerinde aynı biçim olsun diye tek yerde tutuyoruz.
String formatPrice(double value) {
  return '\$${value.toStringAsFixed(2)}';
}
