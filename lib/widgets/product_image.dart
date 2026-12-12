import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// İnternetten görsel gösterir. Yüklenirken dönen çember, hata olursa yedek ikon gösterir.
class ProductImage extends StatelessWidget {
  const ProductImage({super.key, required this.url, this.fit = BoxFit.cover});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.surface,
      child: Image.network(
        url,
        fit: fit,
        // Görsel inerken
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child; // İndi, görseli göster
          return const Center(child: CircularProgressIndicator(strokeWidth: 2));
        },
        // İnternet yoksa / adres bozuksa
        errorBuilder: (context, error, stackTrace) {
          return const Center(
            child: Icon(
              Icons.image_not_supported_outlined,
              color: AppTheme.muted,
            ),
          );
        },
      ),
    );
  }
}
