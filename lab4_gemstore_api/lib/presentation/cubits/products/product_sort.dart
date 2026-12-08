import '../../../domain/entities/entities.dart';

enum ProductSort {
  featured('Implicit'),
  priceAsc('Preț crescător'),
  priceDesc('Preț descrescător'),
  nameAsc('Nume A-Z');

  final String label;
  const ProductSort(this.label);

  /// `featured` păstrează ordinea din API (sortarea din Dart e stabilă,
  /// deci comparatorul întoarce 0).
  int compare(Product a, Product b) => switch (this) {
        ProductSort.featured => 0,
        ProductSort.priceAsc => a.price.compareTo(b.price),
        ProductSort.priceDesc => b.price.compareTo(a.price),
        ProductSort.nameAsc =>
          a.name.toLowerCase().compareTo(b.name.toLowerCase()),
      };
}
