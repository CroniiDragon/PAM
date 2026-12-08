import '../../data/models/models.dart';

enum ProductSort {
  popularity('Popularitate'),
  priceAsc('Preț crescător'),
  priceDesc('Preț descrescător'),
  nameAsc('Nume A-Z'),
  ratingDesc('Rating');

  final String label;
  const ProductSort(this.label);

  int compare(Product a, Product b) => switch (this) {
        ProductSort.popularity => b.popularity.compareTo(a.popularity),
        ProductSort.priceAsc => a.price.compareTo(b.price),
        ProductSort.priceDesc => b.price.compareTo(a.price),
        ProductSort.nameAsc =>
          a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        ProductSort.ratingDesc => b.rating.compareTo(a.rating),
      };
}
