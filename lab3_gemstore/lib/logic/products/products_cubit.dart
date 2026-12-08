import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/models.dart';
import '../../data/repositories/product_repository.dart';
import 'product_sort.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final ProductRepository _repository;

  List<Product> _all = const [];
  List<Category> _categories = const [];
  String _query = '';
  String? _categoryId;
  ProductSort _sort = ProductSort.popularity;

  ProductsCubit(this._repository) : super(const ProductsLoading());

  /// Catalogul complet, necontând filtrele (folosit de ecranul Favorite).
  List<Product> get allProducts => _all;

  /// Încarcă (sau reîncarcă, la Retry) catalogul.
  /// [simulateError] face ca această încărcare să eșueze (pentru demo).
  Future<void> load({bool simulateError = false}) async {
    if (simulateError) _repository.failNextLoad = true;
    emit(const ProductsLoading());
    try {
      final catalog = await _repository.loadCatalog();
      _all = catalog.products;
      _categories = catalog.categories;
      _emitFiltered();
    } on CatalogException catch (e) {
      emit(ProductsError(e.message));
    } catch (e) {
      emit(ProductsError('Eroare neașteptată: $e'));
    }
  }

  void search(String query) {
    _query = query.trim();
    _emitFiltered();
  }

  /// `null` selectează „All”. Apăsarea pe categoria activă o deselectează.
  void selectCategory(String? id) {
    _categoryId = (id == _categoryId) ? null : id;
    _emitFiltered();
  }

  void changeSort(ProductSort sort) {
    _sort = sort;
    _emitFiltered();
  }

  void clearFilters() {
    _query = '';
    _categoryId = null;
    _emitFiltered();
  }

  void _emitFiltered() {
    final q = _query.toLowerCase();
    final visible = _all
        .where((p) => _categoryId == null || p.category == _categoryId)
        .where((p) => q.isEmpty || p.name.toLowerCase().contains(q))
        .toList()
      ..sort(_sort.compare);

    if (visible.isEmpty) {
      emit(ProductsEmpty(
        categories: _categories,
        query: _query,
        categoryId: _categoryId,
        sort: _sort,
      ));
    } else {
      emit(ProductsSuccess(
        products: visible,
        categories: _categories,
        query: _query,
        categoryId: _categoryId,
        sort: _sort,
      ));
    }
  }
}
