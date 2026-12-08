import 'package:equatable/equatable.dart';

import 'color_option.dart';
import 'rating_breakdown.dart';
import 'review.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String imageUrl;
  final String category;
  final double rating;
  final int popularity;

  // Detalii opționale (în JSON există doar pentru unele produse).
  final int ratingCount;
  final int reviewCount;
  final String description;
  final List<String> galleryImageUrls;
  final List<ColorOption> colors;
  final List<String> sizes;
  final Map<String, bool> sizeAvailability;
  final List<RatingBreakdown> ratingBreakdown;
  final List<Review> reviews;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.popularity,
    this.ratingCount = 0,
    this.reviewCount = 0,
    this.description = '',
    this.galleryImageUrls = const [],
    this.colors = const [],
    this.sizes = const [],
    this.sizeAvailability = const {},
    this.ratingBreakdown = const [],
    this.reviews = const [],
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    List<T> list<T>(String key, T Function(Map<String, dynamic>) f) =>
        ((json[key] as List?) ?? const [])
            .map((e) => f(e as Map<String, dynamic>))
            .toList();

    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      currency: (json['currency'] ?? 'USD') as String,
      imageUrl: (json['imageUrl'] ?? '') as String,
      category: json['category'] as String,
      rating: (json['rating'] as num).toDouble(),
      popularity: (json['popularity'] as num?)?.toInt() ?? 0,
      ratingCount: (json['ratingCount'] as num?)?.toInt() ?? 0,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      description: (json['description'] ?? '') as String,
      galleryImageUrls:
          ((json['galleryImageUrls'] as List?) ?? const []).cast<String>(),
      colors: list('availableColors', ColorOption.fromJson),
      sizes: ((json['availableSizes'] as List?) ?? const []).cast<String>(),
      sizeAvailability:
          ((json['sizeAvailability'] as Map?) ?? const {}).cast<String, bool>(),
      ratingBreakdown: list('ratingBreakdown', RatingBreakdown.fromJson),
      reviews: list('reviews', Review.fromJson),
    );
  }

  bool get hasDetails => description.isNotEmpty || colors.isNotEmpty;

  String get priceLabel => '\$${price.toStringAsFixed(2)}';

  @override
  List<Object?> get props => [id, name, price, currency, imageUrl, category, rating];
}
