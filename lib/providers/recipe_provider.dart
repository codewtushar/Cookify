import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/recipe_service.dart';

// API service provider
final recipeServiceProvider = Provider<RecipeService>((ref) {
  return RecipeService();
});

// Recipe state provider
final recipeProvider = StateNotifierProvider<RecipeController, AsyncValue<Recipe?>>((ref) {
  return RecipeController(ref.watch(recipeServiceProvider));
});

// Recipe controller
class RecipeController extends StateNotifier<AsyncValue<Recipe?>> {
  final RecipeService _service;

  RecipeController(this._service) : super(const AsyncData(null));

  Future<Recipe?> generateRecipe({
    required List<String> ingredients,
    required String cuisine,
    required String diet,
    required int cookingTime,
  }) async {
    state = const AsyncLoading();

    try {
      final recipe = await _service.generateRecipe(
        ingredients: ingredients,
        cuisine: cuisine,
        diet: diet,
        cookingTime: cookingTime,
      );

      state = AsyncData(recipe);

      return recipe;
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);

      return null;
    }
  }
}