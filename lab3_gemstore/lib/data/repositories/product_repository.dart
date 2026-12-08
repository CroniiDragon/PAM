import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/models.dart';

/// Rezultatul încărcării: categoriile și catalogul de produse.
class Catalog {
  final List<Category> categories;
  final List<Product> products;

  const Catalog({required this.categories, required this.products});
}

/// Excepție aruncată când datele nu pot fi încărcate sau parsate.
class CatalogException implements Exception {
  final String message;
  const CatalogException(this.message);

  @override
  String toString() => message;
}

/// Încarcă asincron catalogul din fișierul JSON din assets.
class ProductRepository {
  static const defaultAsset = 'assets/data/products.json';

  final AssetBundle _bundle;
  final String assetPath;

  /// Întârziere simulată, ca să se vadă starea Loading.
  final Duration delay;

  /// Dacă e `true`, următoarea încărcare eșuează o singură dată
  /// (util pentru a demonstra starea Error și butonul Retry).
  bool failNextLoad;

  ProductRepository({
    AssetBundle? bundle,
    this.assetPath = defaultAsset,
    this.delay = const Duration(milliseconds: 1500),
    this.failNextLoad = false,
  }) : _bundle = bundle ?? rootBundle;

  Future<Catalog> loadCatalog() async {
    await Future<void>.delayed(delay);

    if (failNextLoad) {
      failNextLoad = false;
      throw const CatalogException('Eroare simulată la încărcarea datelor.');
    }

    try {
      final raw = await _bundle.loadString(assetPath);
      final json = jsonDecode(raw) as Map<String, dynamic>;

      final categories = (json['categories'] as List)
          .map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList();
      final products = (json['products'] as List)
          .map((e) => Product.fromJson(e as Map<String, dynamic>))
          .toList();

      return Catalog(categories: categories, products: products);
    } on CatalogException {
      rethrow;
    } catch (e) {
      throw CatalogException('Datele nu au putut fi citite: $e');
    }
  }
}
