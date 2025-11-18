class Recipe {
  final String idMeal;
  final String strMeal;
  final String strArea;
  final String? strCategory;
  final String? strInstructions;
  final String strMealThumb;
  final String? strYoutube;
  final String? strTags;
  final Map<int, Ingredient> ingredients;
  final bool isCustom;

  Recipe({
    required this.idMeal,
    required this.strMeal,
    required this.strArea,
    this.strCategory,
    this.strInstructions,
    required this.strMealThumb,
    this.strYoutube,
    this.strTags,
    Map<int, Ingredient>? ingredients,
    this.isCustom = false,
  }) : ingredients = ingredients ?? {};

  factory Recipe.fromJson(Map<String, dynamic> json) {
    Map<int, Ingredient> ingredients = {};
    
    for (int i = 1; i <= 20; i++) {
      final ingredientName = json['strIngredient$i'] as String?;
      final measure = json['strMeasure$i'] as String?;
      
      if (ingredientName != null && ingredientName.trim().isNotEmpty) {
        ingredients[i] = Ingredient(
          name: ingredientName.trim(),
          measure: measure?.trim() ?? '',
        );
      }
    }

    return Recipe(
      idMeal: json['idMeal'] as String,
      strMeal: json['strMeal'] as String,
      strArea: json['strArea'] as String? ?? '',
      strCategory: json['strCategory'] as String?,
      strInstructions: json['strInstructions'] as String?,
      strMealThumb: json['strMealThumb'] as String,
      strYoutube: json['strYoutube'] as String?,
      strTags: json['strTags'] as String?,
      ingredients: ingredients,
      isCustom: json['isCustom'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'idMeal': idMeal,
      'strMeal': strMeal,
      'strArea': strArea,
      'strCategory': strCategory,
      'strInstructions': strInstructions,
      'strMealThumb': strMealThumb,
      'strYoutube': strYoutube,
      'strTags': strTags,
      'isCustom': isCustom,
    };

    ingredients.forEach((index, ingredient) {
      json['strIngredient$index'] = ingredient.name;
      json['strMeasure$index'] = ingredient.measure;
    });

    for (int i = 1; i <= 20; i++) {
      if (!ingredients.containsKey(i)) {
        json['strIngredient$i'] = '';
        json['strMeasure$i'] = '';
      }
    }

    return json;
  }

  Recipe copyWith({
    String? strMeal,
    String? strCategory,
    String? strInstructions,
    Map<int, Ingredient>? ingredients,
  }) {
    return Recipe(
      idMeal: idMeal,
      strMeal: strMeal ?? this.strMeal,
      strArea: strArea,
      strCategory: strCategory ?? this.strCategory,
      strInstructions: strInstructions ?? this.strInstructions,
      strMealThumb: strMealThumb,
      strYoutube: strYoutube,
      strTags: strTags,
      ingredients: ingredients ?? this.ingredients,
      isCustom: isCustom,
    );
  }
}

class Ingredient {
  final String name;
  final String measure;

  Ingredient({
    required this.name,
    required this.measure,
  });

  @override
  String toString() {
    return measure.isEmpty ? name : '$measure $name';
  }
}