import '../entities/entities.dart';
import '../repositories/product_repository.dart';

class GetProductDetails {
  final ProductRepository _repository;
  const GetProductDetails(this._repository);

  Future<Result<ProductDetails?>> call(String productId) =>
      _repository.getProductDetails(productId);
}
