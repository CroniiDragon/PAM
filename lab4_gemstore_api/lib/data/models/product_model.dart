import '../../domain/entities/entities.dart';

/// DTO pentru un produs din feed (`featureProducts` / `recommended`).
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
        id: json['id'] as String,
        name: json['name'] as String,
        price: (json['price'] as num).toDouble(),
        currency: (json['currency'] ?? 'USD') as String,
        imageUrl: (json['imageUrl'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'price': price,
        'currency': currency,
        'imageUrl': imageUrl,
      };

  Product toEntity(ProductSection section) => Product(
        id: id,
        name: name,
        price: price,
        currency: currency,
        imageUrl: imageUrl,
        section: section,
      );
}
