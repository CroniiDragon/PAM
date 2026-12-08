import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Id-urile produselor favorite, persistate în shared_preferences.
class FavoritesCubit extends Cubit<Set<String>> {
  static const storageKey = 'favorite_ids';

  final SharedPreferences _prefs;

  FavoritesCubit(this._prefs)
      : super((_prefs.getStringList(storageKey) ?? const []).toSet());

  bool isFavorite(String id) => state.contains(id);

  void toggle(String id) {
    final next = {...state};
    if (!next.remove(id)) next.add(id);
    _save(next);
  }

  void clear() => _save(<String>{});

  void _save(Set<String> next) {
    emit(next);
    _prefs.setStringList(storageKey, next.toList());
  }
}
