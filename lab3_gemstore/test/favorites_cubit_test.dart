import 'package:flutter_test/flutter_test.dart';
import 'package:lab3_gemstore/logic/favorites/favorites_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('toggle adaugă și elimină, cu persistență', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final cubit = FavoritesCubit(prefs);

    expect(cubit.state, isEmpty);
    await cubit.toggle('p001');
    expect(cubit.isFavorite('p001'), isTrue);

    // O instanță nouă citește ce s-a salvat.
    expect(FavoritesCubit(prefs).state, {'p001'});

    await cubit.toggle('p001');
    expect(cubit.isFavorite('p001'), isFalse);
    expect(FavoritesCubit(prefs).state, isEmpty);
  });

  test('clear șterge toate favoritele', () async {
    SharedPreferences.setMockInitialValues({
      FavoritesCubit.storageKey: ['p001', 'p002']
    });
    final prefs = await SharedPreferences.getInstance();
    final cubit = FavoritesCubit(prefs);
    expect(cubit.state.length, 2);
    await cubit.clear();
    expect(cubit.state, isEmpty);
  });
}
