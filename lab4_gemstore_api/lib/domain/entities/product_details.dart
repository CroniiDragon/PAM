import 'package:equatable/equatable.dart';

class ColorOption extends Equatable {
  final String id;
  final String name;

  /// Cod hex, ex: "#E9C5AC".
  final String hex;

  const ColorOption({required this.id, required this.name, required this.hex});

  /// Valoare ARGB pentru `Color(...)`.
  int get argb => int.parse('FF${hex.replaceFirst('#', '')}', radix: 16);

  @override
  List<Object?> get props => [id, name, hex];
}

class RatingBreakdown extends Equatable {
  final int stars;
  final int percentage;

  const RatingBreakdown({required this.stars, required this.percentage});

  @override
  List<Object?> get props => [stars, percentage];
}

class Review extends Equatable {
  final String id;
  final String author;
  final String avatarUrl;
  final double rating;
  final String createdAtLabel;
  final String text;

  const Review({
    required this.id,
    required this.author,
    required this.avatarUrl,
    required this.rating,
    required this.createdAtLabel,
    required this.text,
  });

  @override
  List<Object?> get props =>
      [id, author, avatarUrl, rating, createdAtLabel, text];
}

/// Detaliile complete ale unui produs (din `/feed/details`).
class ProductDetails extends Equatable {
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
  final List<ColorOption> colors;
  final List<String> sizes;
  final Map<String, bool> sizeAvailability;
  final List<RatingBreakdown> ratingBreakdown;
  final List<Review> reviews;

  const ProductDetails({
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

  @override
  List<Object?> get props => [
        id, name, price, currency, mainImageUrl, galleryImageUrls, rating,
        ratingCount, reviewCount, description, colors, sizes,
        sizeAvailability, ratingBreakdown, reviews,
      ];
}
