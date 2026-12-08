import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Ține id-urile produselor favorite și le salvează local.
class FavoritesCubit extends Cubit<Set<String>> {
  static const storageKey = 'favorite_ids';

  final SharedPreferences _prefs;

  FavoritesCubit(this._prefs)
      : super((_prefs.getStringList(storageKey) ?? const <String>[]).toSet());

  bool isFavorite(String id) => state.contains(id);

  Future<void> toggle(String id) async {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    emit(next);
    await _prefs.setStringList(storageKey, next.toList());
  }

  Future<void> clear() async {
    emit(const <String>{});
    await _prefs.remove(storageKey);
  }
}
