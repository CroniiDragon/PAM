import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

/// Imagine de rețea cu placeholder și fallback la eroare.
class AppNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;

  const AppNetworkImage({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFFF1F2F4);
    if (url.isEmpty) {
      return Container(width: width, height: height, color: bg);
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      width: width,
      height: height,
      placeholder: (_, _) => Container(width: width, height: height, color: bg),
      errorWidget: (_, _, _) => Container(
        width: width,
        height: height,
        color: bg,
        child: const Icon(Icons.broken_image_outlined, color: Color(0xFF9CA1AA)),
      ),
    );
  }
}
