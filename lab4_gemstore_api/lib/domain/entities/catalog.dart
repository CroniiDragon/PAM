import 'package:equatable/equatable.dart';

import 'product.dart';

/// Rezultatul feed-ului: numele magazinului și produsele.
class Catalog extends Equatable {
  final String storeName;
  final List<Product> products;

  const Catalog({required this.storeName, required this.products});

  @override
  List<Object?> get props => [storeName, products];
}
