import 'dart:convert';
import 'package:flutter/material.dart';

class ListingImage extends StatelessWidget {
  final String imageUrl;
  final BoxFit fit;
  final String fallbackAsset;

  const ListingImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.fallbackAsset = 'assets/images/cat.jpg',
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.isEmpty) {
      return Image.asset(fallbackAsset, fit: fit);
    }

    if (imageUrl.startsWith('assets/')) {
      return Image.asset(
        imageUrl,
        fit: fit,
        errorBuilder: (_, _, _) => Image.asset(fallbackAsset, fit: fit),
      );
    }

    if (imageUrl.startsWith('data:image/')) {
      final commaIndex = imageUrl.indexOf(',');
      if (commaIndex != -1) {
        try {
          final bytes = base64Decode(imageUrl.substring(commaIndex + 1));
          return Image.memory(
            bytes,
            fit: fit,
            errorBuilder: (_, _, _) => Image.asset(fallbackAsset, fit: fit),
          );
        } catch (_) {
          return Image.asset(fallbackAsset, fit: fit);
        }
      }
    }

    return Image.network(
      imageUrl,
      fit: fit,
      errorBuilder: (_, _, _) => Image.asset(fallbackAsset, fit: fit),
    );
  }
}
