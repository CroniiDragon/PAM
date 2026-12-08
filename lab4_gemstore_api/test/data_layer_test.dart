import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lab4_gemstore/core/error/failures.dart';
import 'package:lab4_gemstore/data/datasources/product_remote_data_source.dart';
import 'package:lab4_gemstore/data/models/catalog_model.dart';
import 'package:lab4_gemstore/data/repositories/product_repository_impl.dart';
import 'package:lab4_gemstore/domain/entities/entities.dart';
import 'package:lab4_gemstore/domain/repositories/product_repository.dart';

String fixture(String name) => File('test/fixtures/$name').readAsStringSync();

ProductRepositoryImpl repoWith(MockClientHandler handler) =>
    ProductRepositoryImpl(ProductRemoteDataSource(MockClient(handler),
        timeout: const Duration(milliseconds: 200)));

http.Response ok(String body) => http.Response(body, 200,
    headers: {'content-type': 'application/json; charset=utf-8'});

void main() {
  test('CatalogModel: fromJson -> toJson -> fromJson păstrează datele', () {
    final model = CatalogModel.fromJson(
        jsonDecode(fixture('feed.json')) as Map<String, dynamic>);
    final again = CatalogModel.fromJson(model.toJson());
    expect(model.featureProducts.length, 3);
    expect(model.recommended.length, 2);
    expect(again.toEntity(), model.toEntity());
  });

  test('getCatalog: mapează feed-ul real în entități', () async {
    final repo = repoWith((req) async {
      expect(req.url.path, '/lab2026/v1/feed');
      return ok(fixture('feed.json'));
    });
    final catalog = (await repo.getCatalog() as Success<Catalog>).value;
    expect(catalog.storeName, 'GemStore');
    expect(catalog.products.length, 5);
    expect(catalog.products.first.id, 'p001');
    expect(catalog.products.first.section, ProductSection.featured);
    expect(catalog.products.last.section, ProductSection.recommended);
    expect(catalog.products.first.price, 39.99);
  });

  test('getProductDetails: p003 are detalii, p001 nu', () async {
    final repo = repoWith((_) async => ok(fixture('feed_details.json')));
    final d3 =
        (await repo.getProductDetails('p003') as Success<ProductDetails?>)
            .value!;
    expect(d3.colors.length, 3);
    expect(d3.colors.first.argb, 0xFFE9C5AC);
    expect(d3.sizeAvailability['L'], true);
    expect(d3.ratingBreakdown.first.stars, 5);
    expect(d3.reviews, isNotEmpty);
    final d1 = await repo.getProductDetails('p001');
    expect((d1 as Success<ProductDetails?>).value, isNull);
  });

  test('erori: server, rețea, timeout, JSON invalid, câmp lipsă', () async {
    Future<Failure> failure(MockClientHandler h) async =>
        ((await repoWith(h).getCatalog()) as Err<Catalog>).failure;

    expect(await failure((_) async => http.Response('x', 500)),
        const ServerFailure(500));
    expect(await failure((_) async => throw const SocketException('x')),
        isA<NetworkFailure>());
    expect(await failure((_) async => throw http.ClientException('x')),
        isA<NetworkFailure>());
    expect(
        await failure((_) => Future.delayed(
            const Duration(seconds: 1), () => ok(fixture('feed.json')))),
        isA<TimeoutFailure>());
    expect(await failure((_) async => ok('not json')), isA<ParseFailure>());
    expect(await failure((_) async => ok('{"featureProducts":[{"id":"a"}]}')),
        isA<ParseFailure>());
  });
}
