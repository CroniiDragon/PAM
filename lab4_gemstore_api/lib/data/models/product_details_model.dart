import '../../domain/entities/entities.dart';

class ColorOptionModel {
  final String id;
  final String name;
  final String value;
  const ColorOptionModel(this.id, this.name, this.value);

  factory ColorOptionModel.fromJson(Map<String, dynamic> j) => ColorOptionModel(
      j['id'] as String, j['name'] as String, j['value'] as String);

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'value': value};

  ColorOption toEntity() => ColorOption(id: id, name: name, hex: value);
}

class RatingBreakdownModel {
  final int stars;
  final int percentage;
  const RatingBreakdownModel(this.stars, this.percentage);

  factory RatingBreakdownModel.fromJson(Map<String, dynamic> j) =>
      RatingBreakdownModel(
          (j['stars'] as num).toInt(), (j['percentage'] as num).toInt());

  Map<String, dynamic> toJson() => {'stars': stars, 'percentage': percentage};

  RatingBreakdown toEntity() =>
      RatingBreakdown(stars: stars, percentage: percentage);
}

class ReviewModel {
  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const ReviewModel({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> j) => ReviewModel(
        id: j['id'] as String,
        author: j['author'] as String,
        avatarUrl: (j['avatarUrl'] ?? '') as String,
        rating: (j['rating'] as num).toDouble(),
        createdAtLabel: (j['createdAtLabel'] ?? '') as String,
        text: (j['text'] ?? '') as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'author': author,
        'avatarUrl': avatarUrl,
        'rating': rating,
        'createdAtLabel': createdAtLabel,
        'text': text,
      };

  Review toEntity() => Review(
        id: id,
        author: author,
        avatarUrl: avatarUrl,
        rating: rating,
        createdAtLabel: createdAtLabel,
        text: text,
      );
}

/// DTO pentru `GET /feed/details` (obiectul `product`).
class ProductDetailsModel {
  final String id;
  final String name;
  final double price;
  final String currency;
  final String mainImageUrl;
  final List<String> galleryImageUrls;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String description;
  final List<ColorOptionModel> colors;
  final List<String> sizes;
  final Map<String, bool> sizeAvailability;
  final List<RatingBreakdownModel> ratingBreakdown;
  final List<ReviewModel> reviews;

  const ProductDetailsModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.mainImageUrl,
    required this.galleryImageUrls,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.description,
    required this.colors,
    required this.sizes,
    required this.sizeAvailability,
    required this.ratingBreakdown,
    required this.reviews,
  });

  /// [json] este răspunsul întreg: `{ "product": {...} }`.
  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    final p = json['product'] as Map<String, dynamic>;
    List<T> list<T>(String key, T Function(Map<String, dynamic>) f) =>
        ((p[key] as List?) ?? const [])
            .map((e) => f(e as Map<String, dynamic>))
            .toList();

    return ProductDetailsModel(
      id: p['id'] as String,
      name: p['name'] as String,
      price: (p['price'] as num).toDouble(),
      currency: (p['currency'] ?? 'USD') as String,
      mainImageUrl: (p['mainImageUrl'] ?? '') as String,
      galleryImageUrls:
          ((p['galleryImageUrls'] as List?) ?? const []).cast<String>(),
      rating: (p['rating'] as num?)?.toDouble() ?? 0,
      ratingCount: (p['ratingCount'] as num?)?.toInt() ?? 0,
      reviewCount: (p['reviewCount'] as num?)?.toInt() ?? 0,
      description: (p['description'] ?? '') as String,
      colors: list('availableColors', ColorOptionModel.fromJson),
      sizes: ((p['availableSizes'] as List?) ?? const []).cast<String>(),
      sizeAvailability:
          ((p['sizeAvailability'] as Map?) ?? const {}).cast<String, bool>(),
      ratingBreakdown: list('ratingBreakdown', RatingBreakdownModel.fromJson),
      reviews: list('reviews', ReviewModel.fromJson),
    );
  }

  Map<String, dynamic> toJson() => {
        'product': {
          'id': id,
          'name': name,
          'price': price,
          'currency': currency,
          'mainImageUrl': mainImageUrl,
          'galleryImageUrls': galleryImageUrls,
          'rating': rating,
          'ratingCount': ratingCount,
          'reviewCount': reviewCount,
          'description': description,
          'availableColors': colors.map((e) => e.toJson()).toList(),
          'availableSizes': sizes,
          'sizeAvailability': sizeAvailability,
          'ratingBreakdown': ratingBreakdown.map((e) => e.toJson()).toList(),
          'reviews': reviews.map((e) => e.toJson()).toList(),
        },
      };

  ProductDetails toEntity() => ProductDetails(
        id: id,
        name: name,
        price: price,
        currency: currency,
        mainImageUrl: mainImageUrl,
        galleryImageUrls: galleryImageUrls,
        rating: rating,
        ratingCount: ratingCount,
        reviewCount: reviewCount,
        description: description,
        colors: colors.map((e) => e.toEntity()).toList(),
        sizes: sizes,
        sizeAvailability: sizeAvailability,
        ratingBreakdown: ratingBreakdown.map((e) => e.toEntity()).toList(),
        reviews: reviews.map((e) => e.toEntity()).toList(),
      );
}
