// lib/core/services/local_fav_service.dart

import 'package:shared_preferences/shared_preferences.dart';

class LocalFavService {
  static const _favKey = "fav_coins";

  Future<void> toggleFavorite(String symbol) async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList(_favKey) ?? [];

    if (favs.contains(symbol)) {
      favs.remove(symbol);
    } else {
      favs.add(symbol);
    }

    await prefs.setStringList(_favKey, favs);
  }

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favKey) ?? [];
  }

  Future<bool> isFavorite(String symbol) async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList(_favKey) ?? [];
    return favs.contains(symbol);
  }
}
