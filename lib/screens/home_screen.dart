import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/recipe_provider.dart';
import 'recipe_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController ingredientController =
  TextEditingController();

  final List<String> ingredients = [
    'Paneer',
    'Onion',
    'Tomato',
    'Capsicum',
  ];

  String selectedCuisine = 'Indian';
  String selectedDiet = 'Vegetarian';
  int cookingTime = 30;

  final List<String> cuisines = [
    'Indian',
    'Italian',
    'Chinese',
    'Mexican',
    'Thai',
    'Continental',
  ];

  void addIngredient() {
    final ingredient = ingredientController.text.trim();

    if (ingredient.isNotEmpty &&
        !ingredients.any(
              (item) => item.toLowerCase() == ingredient.toLowerCase(),
        )) {
      setState(() {
        ingredients.add(ingredient);
        ingredientController.clear();
      });
    }
  }

  void removeIngredient(String ingredient) {
    setState(() {
      ingredients.remove(ingredient);
    });
  }

  @override
  void dispose() {
    ingredientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HEADER
              Row(
                children: [
                  Container(
                      height: 46,
                      width: 46,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4EDDF),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Image.asset("assets/icon/app_icon.png")
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Cookify",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF26372A),
                        ),
                      ),
                      Text(
                        "Your personal AI chef",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.auto_awesome,
                    color: Color(0xFF557C55),
                    size: 25,
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // HERO
              const Text(
                "Let's make\nsomething delicious.",
                style: TextStyle(
                  fontSize: 34,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                  color: Color(0xFF26372A),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Tell us what's in your kitchen. We'll find the perfect recipe for you.",
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 30),

              // INGREDIENTS
              _buildSectionTitle(
                "What's in your kitchen?",
                "Add the ingredients you have",
              ),

              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFE8EAE2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: ingredientController,
                            textCapitalization:
                            TextCapitalization.sentences,
                            onSubmitted: (_) => addIngredient(),
                            decoration: const InputDecoration(
                              hintText: "Add an ingredient...",
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.add_circle_outline,
                                color: Color(0xFF557C55),
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: addIngredient,
                          icon: const Icon(
                            Icons.add_circle,
                            color: Color(0xFF557C55),
                            size: 30,
                          ),
                        ),
                      ],
                    ),

                    const Divider(),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: ingredients.map((ingredient) {
                        return Chip(
                          backgroundColor:
                          const Color(0xFFEAF1E6),
                          side: BorderSide.none,
                          label: Text(
                            ingredient,
                            style: const TextStyle(
                              color: Color(0xFF426443),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          deleteIcon: const Icon(
                            Icons.close,
                            size: 16,
                          ),
                          onDeleted: () =>
                              removeIngredient(ingredient),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // CUISINE
              _buildSectionTitle(
                "Choose your cuisine",
                "What are you craving today?",
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 9,
                runSpacing: 9,
                children: cuisines.map((cuisine) {
                  final isSelected =
                      selectedCuisine == cuisine;

                  return ChoiceChip(
                    label: Text(cuisine),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedCuisine = cuisine;
                      });
                    },
                    selectedColor: const Color(0xFF557C55),
                    backgroundColor: Colors.white,
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFF557C55)
                          : const Color(0xFFE5E8E0),
                    ),
                    labelStyle: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF354438),
                      fontWeight: FontWeight.w500,
                    ),
                    showCheckmark: false,
                  );
                }).toList(),
              ),

              const SizedBox(height: 28),

              // DIET
              _buildSectionTitle(
                "Dietary preference",
                "We'll respect your food choices",
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  _buildDietOption(
                    title: "Vegetarian",
                    icon: Icons.eco_outlined,
                    selected: selectedDiet == "Vegetarian",
                    onTap: () {
                      setState(() {
                        selectedDiet = "Vegetarian";
                      });
                    },
                  ),
                  const SizedBox(width: 12),
                  _buildDietOption(
                    title: "Non-Vegetarian",
                    icon: Icons.set_meal_outlined,
                    selected: selectedDiet == "Non-Vegetarian",
                    onTap: () {
                      setState(() {
                        selectedDiet = "Non-Vegetarian";
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // COOKING TIME
              _buildSectionTitle(
                "Cooking time",
                "How much time do you have?",
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFE8EAE2),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Maximum cooking time",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          "$cookingTime min",
                          style: const TextStyle(
                            color: Color(0xFF557C55),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: cookingTime.toDouble(),
                      min: 10,
                      max: 120,
                      divisions: 11,
                      activeColor: const Color(0xFF557C55),
                      onChanged: (value) {
                        setState(() {
                          cookingTime = value.round();
                        });
                      },
                    ),
                    const Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text("10 min",
                            style: TextStyle(
                                color: Colors.black45,
                                fontSize: 12)),
                        Text("120 min",
                            style: TextStyle(
                                color: Colors.black45,
                                fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // GENERATE BUTTON
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: ingredients.isEmpty ||
                      ref.watch(recipeProvider).isLoading
                      ? null
                      : () async {
                    final recipe = await ref
                        .read(recipeProvider.notifier)
                        .generateRecipe(
                      ingredients: ingredients,
                      cuisine: selectedCuisine,
                      diet: selectedDiet,
                      cookingTime: cookingTime,
                    );

                    if (!context.mounted) return;

                    if (recipe != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => RecipeScreen(recipe: recipe),
                        ),
                      );
                    } else {
                      final error = ref.read(recipeProvider).error;

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Recipe generation failed: $error'),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF557C55),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.grey.shade300,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),

                  child: ref.watch(recipeProvider).isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.auto_awesome, size: 20),
                      SizedBox(width: 10),
                      Text(
                        "Generate My Recipe",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                ),
              ),

              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF26372A),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  Widget _buildDietOption({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 10,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFE8F0E4)
                : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected
                  ? const Color(0xFF557C55)
                  : const Color(0xFFE5E8E0),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: const Color(0xFF557C55),
                size: 25,
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: selected
                      ? const Color(0xFF426443)
                      : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
