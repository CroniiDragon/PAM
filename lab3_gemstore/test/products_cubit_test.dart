import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_gemstore/data/repositories/product_repository.dart';
import 'package:lab3_gemstore/logic/products/product_sort.dart';
import 'package:lab3_gemstore/logic/products/products_cubit.dart';
import 'package:lab3_gemstore/logic/products/products_state.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<ProductsCubit> loaded({bool fail = false}) async {
    final cubit = ProductsCubit(
        ProductRepository(delay: Duration.zero, failNextLoad: fail));
    await cubit.load();
    return cubit;
  }

  test('stare inițială Loading, apoi Success', () async {
    final cubit = ProductsCubit(ProductRepository(delay: Duration.zero));
    expect(cubit.state, isA<ProductsLoading>());
    await cubit.load();
    final s = cubit.state as ProductsSuccess;
    expect(s.products.length, 8);
  });

  test('eroare -> Error, retry -> Success', () async {
    final cubit = await loaded(fail: true);
    expect(cubit.state, isA<ProductsError>());
    await cubit.load();
    expect(cubit.state, isA<ProductsSuccess>());
  });

  test('căutarea filtrează după nume (case-insensitive)', () async {
    final cubit = await loaded();
    cubit.search('HOODIE');
    final s = cubit.state as ProductsSuccess;
    expect(s.products.map((p) => p.id), containsAll(['p004', 'p006']));
    expect(s.products.every((p) => p.name.toLowerCase().contains('hoodie')),
        isTrue);
  });

  test('căutare fără rezultate -> Empty, clearFilters -> Success', () async {
    final cubit = await loaded();
    cubit.search('zzz');
    expect(cubit.state, isA<ProductsEmpty>());
    cubit.clearFilters();
    expect(cubit.state, isA<ProductsSuccess>());
  });

  test('filtrare pe categorie și deselectare', () async {
    final cubit = await loaded();
    cubit.selectCategory('men');
    var s = cubit.state as ProductsSuccess;
    expect(s.products.every((p) => p.category == 'men'), isTrue);
    cubit.selectCategory('men');
    s = cubit.state as ProductsSuccess;
    expect(s.categoryId, isNull);
    expect(s.products.length, 8);
  });

  test('categorie fără produse (beauty) -> Empty', () async {
    final cubit = await loaded();
    cubit.selectCategory('beauty');
    expect(cubit.state, isA<ProductsEmpty>());
  });

  test('sortare după preț', () async {
    final cubit = await loaded();
    cubit.changeSort(ProductSort.priceAsc);
    var prices =
        (cubit.state as ProductsSuccess).products.map((p) => p.price).toList();
    expect(prices, [...prices]..sort());
    cubit.changeSort(ProductSort.priceDesc);
    prices =
        (cubit.state as ProductsSuccess).products.map((p) => p.price).toList();
    expect(prices, ([...prices]..sort()).reversed.toList());
  });
}
