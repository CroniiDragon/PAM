import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_gemstore/core/error/failures.dart';
import 'package:lab4_gemstore/domain/entities/entities.dart';
import 'package:lab4_gemstore/domain/repositories/product_repository.dart';
import 'package:lab4_gemstore/domain/usecases/get_catalog.dart';
import 'package:lab4_gemstore/domain/usecases/get_product_details.dart';
import 'package:lab4_gemstore/presentation/cubits/favorites/favorites_cubit.dart';
import 'package:lab4_gemstore/presentation/cubits/product_details/product_details_cubit.dart';
import 'package:lab4_gemstore/presentation/cubits/products/product_sort.dart';
import 'package:lab4_gemstore/presentation/cubits/products/products_cubit.dart';
import 'package:lab4_gemstore/presentation/cubits/products/products_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _p1 = Product(
    id: 'p1', name: 'Sweater', price: 40, currency: 'USD', imageUrl: '',
    section: ProductSection.featured);
const _p2 = Product(
    id: 'p2', name: 'Dress', price: 45, currency: 'USD', imageUrl: '',
    section: ProductSection.featured);
const _p3 = Product(
    id: 'p3', name: 'Hoodie', price: 29, currency: 'USD', imageUrl: '',
    section: ProductSection.recommended);

class FakeRepo implements ProductRepository {
  Result<Catalog> catalog =
      const Success(Catalog(storeName: 'Shop', products: [_p1, _p2, _p3]));
  Result<ProductDetails?> details = const Success(null);

  @override
  Future<Result<Catalog>> getCatalog() async => catalog;

  @override
  Future<Result<ProductDetails?>> getProductDetails(String id) async => details;
}

void main() {
  group('ProductsCubit', () {
    late FakeRepo repo;
    late ProductsCubit cubit;
    setUp(() {
      repo = FakeRepo();
      cubit = ProductsCubit(GetCatalog(repo));
    });

    test('starea inițială este Loading', () {
      expect(cubit.state, isA<ProductsLoading>());
    });

    test('load: Loading -> Success (ordinea din API)', () async {
      final states = <ProductsState>[];
      cubit.stream.listen(states.add);
      await cubit.load();
      await Future<void>.delayed(Duration.zero);
      expect(states.first, isA<ProductsLoading>());
      final s = cubit.state as ProductsSuccess;
      expect(s.products.map((p) => p.id), ['p1', 'p2', 'p3']);
      expect(s.storeName, 'Shop');
    });

    test('load: eșec -> Error, apoi retry -> Success', () async {
      repo.catalog = const Err(NetworkFailure());
      await cubit.load();
      expect(cubit.state, isA<ProductsError>());
      expect((cubit.state as ProductsError).message, const NetworkFailure().message);
      repo.catalog =
          const Success(Catalog(storeName: 'Shop', products: [_p1]));
      await cubit.load();
      expect(cubit.state, isA<ProductsSuccess>());
    });

    test('catalog gol -> Empty fără filtre active', () async {
      repo.catalog = const Success(Catalog(storeName: 'Shop', products: []));
      await cubit.load();
      expect(cubit.state, isA<ProductsEmpty>());
      expect((cubit.state as ProductsEmpty).hasActiveFilters, false);
    });

    test('căutare, secțiune, sortare, reset', () async {
      await cubit.load();
      cubit.search('dre');
      expect((cubit.state as ProductsSuccess).products.map((p) => p.id), ['p2']);
      cubit.search('zzz');
      expect(cubit.state, isA<ProductsEmpty>());
      cubit.clearFilters();
      expect((cubit.state as ProductsSuccess).products.length, 3);

      cubit.selectSection(ProductSection.recommended);
      expect((cubit.state as ProductsSuccess).products.map((p) => p.id), ['p3']);
      cubit.selectSection(ProductSection.recommended); // deselectare
      expect((cubit.state as ProductsSuccess).products.length, 3);

      cubit.changeSort(ProductSort.priceAsc);
      expect((cubit.state as ProductsSuccess).products.map((p) => p.id),
          ['p3', 'p1', 'p2']);
      cubit.changeSort(ProductSort.nameAsc);
      expect((cubit.state as ProductsSuccess).products.map((p) => p.id),
          ['p2', 'p3', 'p1']);
    });
  });

  group('ProductDetailsCubit', () {
    test('Loaded / Unavailable / Error', () async {
      final repo = FakeRepo();
      final cubit = ProductDetailsCubit(GetProductDetails(repo), 'p1');
      expect(cubit.state, isA<DetailsLoading>());

      await cubit.load();
      expect(cubit.state, isA<DetailsUnavailable>());

      repo.details = const Err(TimeoutFailure());
      await cubit.load();
      expect(cubit.state, isA<DetailsError>());

      const d = ProductDetails(
          id: 'p1', name: 'n', price: 1, currency: 'USD', mainImageUrl: '',
          galleryImageUrls: [], rating: 4, ratingCount: 1, reviewCount: 1,
          description: 'd', colors: [], sizes: [], sizeAvailability: {},
          ratingBreakdown: [], reviews: []);
      repo.details = const Success(d);
      await cubit.load();
      expect((cubit.state as DetailsLoaded).details, d);
    });
  });

  group('FavoritesCubit', () {
    test('toggle, persistență, clear', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final cubit = FavoritesCubit(prefs);
      cubit.toggle('p1');
      cubit.toggle('p2');
      cubit.toggle('p1');
      expect(cubit.state, {'p2'});
      expect(FavoritesCubit(prefs).state, {'p2'});
      cubit.clear();
      expect(cubit.state, isEmpty);
    });
  });
}
