import 'package:equatable/equatable.dart';

import '../../../domain/entities/entities.dart';
import 'product_sort.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();
}

/// Cererea HTTP este în curs.
class ProductsLoading extends ProductsState {
  const ProductsLoading();

  @override
  List<Object?> get props => [];
}

/// Cererea a eșuat; [message] vine din `Failure`.
class ProductsError extends ProductsState {
  final String message;
  const ProductsError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Date încărcate: poartă filtrele active, ca UI-ul (căutare, chips,
/// sortare) să rămână vizibil și în starea Empty.
sealed class ProductsData extends ProductsState {
  final String storeName;
  final String query;

  /// `null` = toate secțiunile.
  final ProductSection? section;
  final ProductSort sort;

  const ProductsData({
    required this.storeName,
    required this.query,
    required this.section,
    required this.sort,
  });

  bool get hasActiveFilters => query.isNotEmpty || section != null;
}

class ProductsSuccess extends ProductsData {
  final List<Product> products;

  const ProductsSuccess({
    required this.products,
    required super.storeName,
    required super.query,
    required super.section,
    required super.sort,
  });

  @override
  List<Object?> get props => [products, storeName, query, section, sort];
}

/// Niciun produs (catalog gol sau filtre fără rezultate).
class ProductsEmpty extends ProductsData {
  const ProductsEmpty({
    required super.storeName,
    required super.query,
    required super.section,
    required super.sort,
  });

  @override
  List<Object?> get props => [storeName, query, section, sort];
}
