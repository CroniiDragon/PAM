import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab4_gemstore/app.dart';
import 'package:lab4_gemstore/core/error/failures.dart';
import 'package:lab4_gemstore/domain/entities/entities.dart';
import 'package:lab4_gemstore/domain/repositories/product_repository.dart';
import 'package:lab4_gemstore/presentation/widgets/favorite_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _sweater = Product(
    id: 'p001', name: 'Turtleneck Sweater', price: 39.99, currency: 'USD',
    imageUrl: '', section: ProductSection.featured);
const _hoodie = Product(
    id: 'p004', name: 'White fashion hoodie', price: 29, currency: 'USD',
    imageUrl: '', section: ProductSection.recommended);

class FakeRepo implements ProductRepository {
  int catalogCalls = 0;

  @override
  Future<Result<Catalog>> getCatalog() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    // Prima cerere eșuează (rețea), a doua reușește -> testează Retry.
    if (++catalogCalls == 1) return const Err(NetworkFailure());
    return const Success(
        Catalog(storeName: 'GemStore', products: [_sweater, _hoodie]));
  }

  @override
  Future<Result<ProductDetails?>> getProductDetails(String id) async =>
      const Success(null);
}

void main() {
  testWidgets('Loading -> Error -> Retry -> catalog -> Empty -> favorite',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(GemStoreApp(prefs: prefs, repository: FakeRepo()));
    expect(find.text('Se încarcă produsele...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(const NetworkFailure().message), findsOneWidget);

    await tester.tap(find.text('Reîncearcă'));
    await tester.pump();
    expect(find.text('Se încarcă produsele...'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text('Turtleneck Sweater'), findsOneWidget);
    expect(find.text('Featured'), findsOneWidget);

    await tester.tap(find.text('Recommended'));
    await tester.pump();
    expect(find.text('Turtleneck Sweater'), findsNothing);
    expect(find.text('White fashion hoodie'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    expect(find.text('Niciun rezultat'), findsOneWidget);
    await tester.tap(find.text('Resetează filtrele'));
    await tester.pump();
    expect(find.text('Turtleneck Sweater'), findsOneWidget);

    await tester.tap(find.byType(FavoriteButton).first);
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // Detalii: produsul nu are detalii pe server -> mesaj.
    await tester.tap(find.text('Turtleneck Sweater'));
    await tester.pumpAndSettle();
    expect(find.text('Detalii produs'), findsOneWidget);
    expect(find.textContaining('nu sunt disponibile'), findsOneWidget);
  });
}
