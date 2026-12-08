import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource _remote;
  const ProductRepositoryImpl(this._remote);

  @override
  Future<Result<Catalog>> getCatalog() =>
      _guard(() async => (await _remote.fetchCatalog()).toEntity());

  @override
  Future<Result<ProductDetails?>> getProductDetails(String productId) =>
      _guard<ProductDetails?>(() async {
        final details = (await _remote.fetchProductDetails()).toEntity();
        // API-ul întoarce mereu același produs, indiferent de id.
        return details.id == productId ? details : null;
      });

  Future<Result<T>> _guard<T>(Future<T> Function() action) async {
    try {
      return Success<T>(await action());
    } on ServerException catch (e) {
      return Err<T>(ServerFailure(e.statusCode));
    } on NetworkException {
      return const Err(NetworkFailure());
    } on RequestTimeoutException {
      return const Err(TimeoutFailure());
    } on ParseException {
      return const Err(ParseFailure());
    } catch (_) {
      // Câmp lipsă / tip greșit în JSON (TypeError etc.).
      return const Err(ParseFailure());
    }
  }
}
