import 'package:flutter/material.dart';
import '../services/recipe_service.dart';

class RecipeScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeScreen({
    super.key,
    required this.recipe,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Recipe'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              recipe.name,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(recipe.description),
            const SizedBox(height: 20),

            Text('Prep time: ${recipe.prepTimeMinutes} min'),
            Text('Cooking time: ${recipe.cookingTimeMinutes} min'),
            Text('Difficulty: ${recipe.difficulty}'),
            Text('Servings: ${recipe.servings}'),

            const SizedBox(height: 24),
            const Text(
              'Ingredients',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...recipe.ingredients.map(
                  (ingredient) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(ingredient.name),
                subtitle: Text(ingredient.quantity),
                trailing: Icon(
                  ingredient.fromUserInput
                      ? Icons.check_circle
                      : Icons.add_circle_outline,
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Instructions',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            ...recipe.instructions.asMap().entries.map(
                  (entry) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  child: Text('${entry.key + 1}'),
                ),
                title: Text(entry.value),
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Nutrition (per serving)',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Text('Calories: ${recipe.nutrition.caloriesPerServing} kcal'),
            Text('Protein: ${recipe.nutrition.protein} g'),
            Text('Carbohydrates: ${recipe.nutrition.carbohydrates} g'),
            Text('Fat: ${recipe.nutrition.fat} g'),

            const SizedBox(height: 20),
            const Text(
              'Nutrition values are AI-generated estimates.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
