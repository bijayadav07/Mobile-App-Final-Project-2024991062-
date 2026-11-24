import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'favorite_meals';

  static Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? storedList = prefs.getStringList(_key);
    if (storedList == null) return [];
    return storedList
        .map((item) => Meal.fromStoredJson(jsonDecode(item)))
        .toList();
  }

  static Future<bool> isFavorite(String mealId) async {
    final favorites = await getFavorites();
    return favorites.any((meal) => meal.idMeal == mealId);
  }

  static Future<void> toggleFavorite(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    final existingIndex = favorites.indexWhere((m) => m.idMeal == meal.idMeal);
    if (existingIndex >= 0) {
      favorites.removeAt(existingIndex);
    } else {
      favorites.add(meal);
    }

    final encodedList = favorites.map((m) => jsonEncode(m.toJson())).toList();
    await prefs.setStringList(_key, encodedList);
  }
}
