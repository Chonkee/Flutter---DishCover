import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';

class ApiService {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Recipe>> fetchRecipesByCountry(String country) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/filter.php?a=$country'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List?;

        if (meals == null) return [];

        List<Recipe> recipes = [];
        for (var meal in meals.take(12)) {
          final detailedRecipe = await fetchRecipeDetails(meal['idMeal']);
          if (detailedRecipe != null) {
            recipes.add(detailedRecipe);
          }
        }
        return recipes;
      }
      return [];
    } catch (e) {
      print('Error fetching recipes: $e');
      return [];
    }
  }

  Future<Recipe?> fetchRecipeDetails(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/lookup.php?i=$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List?;

        if (meals != null && meals.isNotEmpty) {
          return Recipe.fromJson(meals[0]);
        }
      }
      return null;
    } catch (e) {
      print('Error fetching recipe details: $e');
      return null;
    }
  }
}