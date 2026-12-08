import '../entities/entities.dart';
import '../repositories/product_repository.dart';

class GetCatalog {
  final ProductRepository _repository;
  const GetCatalog(this._repository);

  Future<Result<Catalog>> call() => _repository.getCatalog();
}
