import 'package:dio/dio.dart';

const _apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'http://10.0.2.2:8000', // For Android emulator
);

class RecipeIngredient {
  final String name;
  final String quantity;
  final bool fromUserInput;

  RecipeIngredient({
    required this.name,
    required this.quantity,
    required this.fromUserInput,
  });

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) {
    return RecipeIngredient(
      name: json['name'] ?? '',
      quantity: json['quantity'] ?? '',
      fromUserInput: json['from_user_input'] ?? false,
    );
  }
}

class NutritionEstimate {
  final int caloriesPerServing;
  final double protein;
  final double carbohydrates;
  final double fat;

  NutritionEstimate({
    required this.caloriesPerServing,
    required this.protein,
    required this.carbohydrates,
    required this.fat,
  });

  factory NutritionEstimate.fromJson(Map<String, dynamic> json) {
    return NutritionEstimate(
      caloriesPerServing: (json['calories_per_serving'] as num).toInt(),
      protein: (json['protein_g'] as num).toDouble(),
      carbohydrates: (json['carbohydrates_g'] as num).toDouble(),
      fat: (json['fat_g'] as num).toDouble(),
    );
  }
}

class Recipe {
  final String name;
  final String description;
  final int prepTimeMinutes;
  final int cookingTimeMinutes;
  final String difficulty;
  final int servings;
  final List<RecipeIngredient> ingredients;
  final List<String> instructions;
  final NutritionEstimate nutrition;

  Recipe({
    required this.name,
    required this.description,
    required this.prepTimeMinutes,
    required this.cookingTimeMinutes,
    required this.difficulty,
    required this.servings,
    required this.ingredients,
    required this.instructions,
    required this.nutrition,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      name: json['name'],
      description: json['description'],
      prepTimeMinutes: json['prep_time_minutes'],
      cookingTimeMinutes: json['cooking_time_minutes'],
      difficulty: json['difficulty'],
      servings: json['servings'],
      ingredients: (json['ingredients'] as List)
          .map((item) => RecipeIngredient.fromJson(item))
          .toList(),
      instructions: List<String>.from(json['instructions']),
      nutrition: NutritionEstimate.fromJson(json['nutrition']),
    );
  }
}


//api service
class RecipeService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _apiBaseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 90),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );

  Future<Recipe> generateRecipe({
    required List<String> ingredients,
    required String cuisine,
    required String diet,
    required int cookingTime,
  }) async {
    final response = await _dio.post(
      '/generate-recipe',
      data: {
        'ingredients': ingredients,
        'cuisine': cuisine,
        'diet': diet,
        'cooking_time': cookingTime,
      },
    );

    final data = response.data as Map<String, dynamic>;

    if (data['success'] != true || data['recipe'] == null) {
      throw Exception('Unable to generate recipe');
    }

    return Recipe.fromJson(
      data['recipe'] as Map<String, dynamic>,
    );
  }
}
