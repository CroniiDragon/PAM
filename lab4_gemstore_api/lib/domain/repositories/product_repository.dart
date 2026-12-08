import '../../core/error/failures.dart';
import '../entities/entities.dart';

/// Rezultat simplu: fie valoare, fie [Failure] (fără pachete externe).
sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

class Err<T> extends Result<T> {
  final Failure failure;
  const Err(this.failure);
}

/// Contractul stratului Domain; implementat în Data.
abstract interface class ProductRepository {
  Future<Result<Catalog>> getCatalog();

  /// Detaliile produsului [productId]. `Success(null)` = serverul nu are
  /// detalii pentru acest produs.
  Future<Result<ProductDetails?>> getProductDetails(String productId);
}
