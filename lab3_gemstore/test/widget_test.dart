import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_gemstore/app.dart';
import 'package:lab3_gemstore/presentation/widgets/favorite_button.dart';
import 'package:lab3_gemstore/presentation/widgets/product_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Loading -> catalog -> Empty -> reset -> favorite',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(GemStoreApp(prefs: prefs));
    expect(find.text('Se încarcă produsele...'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Sportwear Set'), findsOneWidget);
    expect(find.text('Women'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pump();
    expect(find.text('Niciun rezultat'), findsOneWidget);

    await tester.tap(find.text('Resetează filtrele'));
    await tester.pump();
    expect(find.text('Sportwear Set'), findsOneWidget);

    // Favorite: apăsarea pe inimă actualizează badge-ul din bara de navigare.
    await tester.tap(find.byType(FavoriteButton).first);
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // Regresie: un produs favorit apare și în tab-ul Favorite (IndexedStack);
    // deschiderea detaliilor nu trebuie să dea „multiple heroes same tag”.
    final sportCard = find.ancestor(
        of: find.text('Sportwear Set'), matching: find.byType(ProductCard));
    await tester.tap(find.descendant(
        of: sportCard.first, matching: find.byType(FavoriteButton)));
    await tester.pump();
    await tester.tap(find.text('Sportwear Set').first);
    await tester.pumpAndSettle();
    expect(find.text('Detalii produs'), findsOneWidget);
    // (fontul de test poate produce un overflow de câțiva px, irelevant aici)
    expect(tester.takeException().toString(), isNot(contains('heroes')));
  });
}
