import 'package:equatable/equatable.dart';

import '../../data/models/models.dart';
import 'product_sort.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();
}

/// Datele se încarcă.
class ProductsLoading extends ProductsState {
  const ProductsLoading();

  @override
  List<Object?> get props => [];
}

/// Încărcarea a eșuat.
class ProductsError extends ProductsState {
  final String message;
  const ProductsError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Starea cu date încărcate: poartă filtrele active, ca UI-ul
/// (căutare, chips, sortare) să rămână vizibil și în starea Empty.
sealed class ProductsData extends ProductsState {
  final List<Category> categories;
  final String query;

  /// `null` = toate categoriile.
  final String? categoryId;
  final ProductSort sort;

  const ProductsData({
    required this.categories,
    required this.query,
    required this.categoryId,
    required this.sort,
  });

  bool get hasActiveFilters => query.isNotEmpty || categoryId != null;
}

/// Există produse de afișat.
class ProductsSuccess extends ProductsData {
  final List<Product> products;

  const ProductsSuccess({
    required this.products,
    required super.categories,
    required super.query,
    required super.categoryId,
    required super.sort,
  });

  @override
  List<Object?> get props => [products, categories, query, categoryId, sort];
}

/// Nu există niciun produs (catalog gol sau filtre fără rezultate).
class ProductsEmpty extends ProductsData {
  const ProductsEmpty({
    required super.categories,
    required super.query,
    required super.categoryId,
    required super.sort,
  });

  @override
  List<Object?> get props => [categories, query, categoryId, sort];
}
