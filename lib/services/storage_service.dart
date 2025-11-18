import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/recipe.dart';

class StorageService {
  static const String _favoritesKey = 'dishcover_favorites';

  Future<void> saveFavorites(List<Recipe> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = favorites.map((recipe) => recipe.toJson()).toList();
    await prefs.setString(_favoritesKey, json.encode(jsonList));
  }

  Future<List<Recipe>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_favoritesKey);

    if (jsonString == null) return [];

    final jsonList = json.decode(jsonString) as List;
    return jsonList.map((json) => Recipe.fromJson(json)).toList();
  }

  Future<void> addFavorite(Recipe recipe) async {
    final favorites = await loadFavorites();
    if (!favorites.any((fav) => fav.idMeal == recipe.idMeal)) {
      favorites.add(recipe);
      await saveFavorites(favorites);
    }
  }

  Future<void> removeFavorite(String recipeId) async {
    final favorites = await loadFavorites();
    favorites.removeWhere((recipe) => recipe.idMeal == recipeId);
    await saveFavorites(favorites);
  }

  Future<void> updateFavorite(Recipe updatedRecipe) async {
    final favorites = await loadFavorites();
    final index = favorites.indexWhere((fav) => fav.idMeal == updatedRecipe.idMeal);
    
    if (index != -1) {
      favorites[index] = updatedRecipe;
      await saveFavorites(favorites);
    }
  }
}