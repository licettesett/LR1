import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_places_ids';

  Future<void> saveFavorite(int placeId, bool isFavorite) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = getFavoritesSync(prefs);
    
    if (isFavorite) {
      if (!favorites.contains(placeId)) {
        favorites.add(placeId);
      }
    } else {
      favorites.remove(placeId);
    }
    
    await prefs.setStringList(_favoritesKey, favorites.map((e) => e.toString()).toList());
  }

  Future<bool> isFavorite(int placeId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = getFavoritesSync(prefs);
    return favorites.contains(placeId);
  }

  List<int> getFavoritesSync(SharedPreferences prefs) {
    final favoritesStr = prefs.getStringList(_favoritesKey) ?? [];
    return favoritesStr.map((e) => int.parse(e)).toList();
  }
}