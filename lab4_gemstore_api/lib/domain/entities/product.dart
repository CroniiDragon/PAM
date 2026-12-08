import 'package:equatable/equatable.dart';

/// Secțiunea din feed din care provine produsul.
enum ProductSection {
  featured('Featured'),
  recommended('Recommended');

  final String label;
  const ProductSection(this.label);
}

/// Produs din lista (feed). Entitate pură de domeniu.
class Product extends Equatable {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;
  final ProductSection section;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.section,
  });

  String get priceLabel => '\$${price.toStringAsFixed(2)}';

  @override
  List<Object?> get props => [id, name, price, currency, imageUrl, section];
}
