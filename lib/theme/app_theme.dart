import 'package:flutter/material.dart';

/// Uygulamanın renkleri ve ortak stilleri (sıcak palet: kırmızı - turuncu - sarı).
class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFFC62F1E); // Domates kırmızısı
  static const Color accent = Color(0xFFC2410C); // Yanık turuncu (fiyatlar)
  static const Color highlight = Color(0xFFF9B31A); // Bal sarısı
  static const Color background = Color(0xFFF7D9A6); // Bal rengi zemin
  static const Color card = Color(0xFFFFF1D6); // Kart rengi (zeminden açık)
  static const Color surface = Color(0xFFF0C78A); // Arama kutusu vb.
  static const Color border = Color(0xFFDDB070); // Çerçeve
  static const Color text = Color(0xFF3A1B10); // Koyu kahve
  static const Color muted = Color(0xFF7A4E36); // Soluk yazı

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primary,
        onPrimary: Colors.white,
        secondary: accent,
        onSecondary: Colors.white,
        surface: card, // Dialog ve kart zemini
        onSurface: text,
        inverseSurface: text, // SnackBar zemini
        onInverseSurface: background,
      ),
      scaffoldBackgroundColor: background,
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Kırmızı, yuvarlak köşeli ana buton stili (Sepete Ekle, Ödemeye Geç).
  static ButtonStyle get primaryButton {
    return ElevatedButton.styleFrom(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      disabledBackgroundColor: const Color(0xFFE2BE86),
      disabledForegroundColor: const Color(0xFF8C6B4A),
      elevation: 0,
      minimumSize: const Size.fromHeight(52),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    );
  }
}
