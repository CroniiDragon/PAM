import 'package:flutter/material.dart';

import '../../domain/entities/entities.dart';
import 'product_card.dart';

/// Grilă cu 2 coloane de [ProductCard], folosită în catalog și în favorite.
class ProductGrid extends StatelessWidget {
  final List<Product> products;
  final ValueChanged<Product> onProductTap;
  final String heroScope;

  const ProductGrid({
    super.key,
    required this.products,
    required this.onProductTap,
    this.heroScope = '',
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.66,
      ),
      itemCount: products.length,
      itemBuilder: (context, i) => ProductCard(
        product: products[i],
        heroScope: heroScope,
        onTap: () => onProductTap(products[i]),
      ),
    );
  }
}
