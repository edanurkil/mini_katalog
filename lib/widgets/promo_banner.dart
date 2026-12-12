import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ana sayfadaki banner. Görsel projenin içinden (assets) gelir: Image.asset
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/images/banner.png',
        width: double.infinity,
        height: 100,
        fit: BoxFit.cover,
        // Dosya bozuksa uygulama çökmesin, yedek bir kutu göster.
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: double.infinity,
            height: 100,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppTheme.surface),
            child: const Text(
              'GIFT STORE',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
            ),
          );
        },
      ),
    );
  }
}
