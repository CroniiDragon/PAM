import 'package:flutter/material.dart';

import '../../core/app_theme.dart';
import '../../data/models/models.dart';
import 'app_network_image.dart';
import 'favorite_button.dart';

/// Tag-ul Hero comun între card și ecranul de detalii.
/// [scope] diferențiază ecranele care afișează simultan același produs.
String productHeroTag(String productId, [String scope = '']) =>
    'product-image-$scope-$productId';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final String heroScope;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.heroScope = '',
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: Hero(
                    tag: productHeroTag(product.id, heroScope),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AppNetworkImage(url: product.imageUrl),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: FavoriteButton(productId: product.id),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.ink,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              Text(
                product.priceLabel,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.ink,
                ),
              ),
              const Spacer(),
              const Icon(Icons.star_rounded, size: 16, color: Color(0xFFFFB400)),
              const SizedBox(width: 2),
              Text(
                product.rating.toStringAsFixed(1),
                style: textTheme.bodySmall?.copyWith(color: AppTheme.muted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
