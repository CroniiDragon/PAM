import '../../domain/entities/entities.dart';
import 'product_model.dart';

/// DTO pentru răspunsul `GET /feed` (doar câmpurile folosite de aplicație).
class CatalogModel {
  final String storeName;
  final List<ProductModel> featureProducts;
  final List<ProductModel> recommended;

  const CatalogModel({
    required this.storeName,
    required this.featureProducts,
    required this.recommended,
  });

  factory CatalogModel.fromJson(Map<String, dynamic> json) {
    List<ProductModel> products(String key) =>
        ((json[key] as List?) ?? const [])
            .map((e) => ProductModel.fromJson(e as Map<String, dynamic>))
            .toList();

    return CatalogModel(
      storeName: (json['storeName'] ?? 'GemStore') as String,
      featureProducts: products('featureProducts'),
      recommended: products('recommended'),
    );
  }

  Map<String, dynamic> toJson() => {
        'storeName': storeName,
        'featureProducts': featureProducts.map((e) => e.toJson()).toList(),
        'recommended': recommended.map((e) => e.toJson()).toList(),
      };

  Catalog toEntity() => Catalog(
        storeName: storeName,
        products: [
          for (final p in featureProducts) p.toEntity(ProductSection.featured),
          for (final p in recommended) p.toEntity(ProductSection.recommended),
        ],
      );
}
