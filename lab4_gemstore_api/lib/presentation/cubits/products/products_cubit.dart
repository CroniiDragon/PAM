import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/entities.dart';
import '../../../domain/repositories/product_repository.dart';
import '../../../domain/usecases/get_catalog.dart';
import 'product_sort.dart';
import 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetCatalog _getCatalog;

  List<Product> _all = const [];
  String _storeName = 'GemStore';
  String _query = '';
  ProductSection? _section;
  ProductSort _sort = ProductSort.featured;

  ProductsCubit(this._getCatalog) : super(const ProductsLoading());

  /// Catalogul complet, fără filtre (folosit de ecranul Favorite).
  List<Product> get allProducts => _all;

  /// Încarcă (sau reîncarcă, la Retry) feed-ul de pe server.
  Future<void> load() async {
    emit(const ProductsLoading());
    final result = await _getCatalog();
    switch (result) {
      case Success(:final value):
        _all = value.products;
        _storeName = value.storeName;
        _emitFiltered();
      case Err(:final failure):
        emit(ProductsError(failure.message));
    }
  }

  void search(String query) {
    _query = query.trim();
    _emitFiltered();
  }

  /// A doua apăsare pe secțiunea activă o deselectează.
  void selectSection(ProductSection? section) {
    _section = (section == _section) ? null : section;
    _emitFiltered();
  }

  void changeSort(ProductSort sort) {
    _sort = sort;
    _emitFiltered();
  }

  void clearFilters() {
    _query = '';
    _section = null;
    _emitFiltered();
  }

  void _emitFiltered() {
    final q = _query.toLowerCase();
    final visible = _all
        .where((p) => _section == null || p.section == _section)
        .where((p) => q.isEmpty || p.name.toLowerCase().contains(q))
        .toList()
      ..sort(_sort.compare);

    if (visible.isEmpty) {
      emit(ProductsEmpty(
          storeName: _storeName, query: _query, section: _section, sort: _sort));
    } else {
      emit(ProductsSuccess(
        products: visible,
        storeName: _storeName,
        query: _query,
        section: _section,
        sort: _sort,
      ));
    }
  }
}
