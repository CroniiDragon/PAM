import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_gemstore/data/repositories/product_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('încarcă catalogul din assets', () async {
    final repo = ProductRepository(delay: Duration.zero);
    final catalog = await repo.loadCatalog();
    expect(catalog.products.length, 8);
    expect(catalog.categories.length, 4);
  });

  test('eșuează o singură dată când failNextLoad e true', () async {
    final repo = ProductRepository(delay: Duration.zero, failNextLoad: true);
    expect(repo.loadCatalog(), throwsA(isA<CatalogException>()));
    await Future<void>.delayed(Duration.zero);
    final catalog = await repo.loadCatalog();
    expect(catalog.products, isNotEmpty);
  });

  test('asset inexistent -> CatalogException', () async {
    final repo =
        ProductRepository(delay: Duration.zero, assetPath: 'assets/nu_exista.json');
    expect(repo.loadCatalog(), throwsA(isA<CatalogException>()));
  });
}
