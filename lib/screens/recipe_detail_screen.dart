import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/recipe_provider.dart';
import '../material.dart';

class RecipeDetailScreen extends StatefulWidget {
  final int recipeId;
  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeProvider>().fetchRecipeDetails(widget.recipeId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<RecipeProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) return const Center(child: CircularProgressIndicator(color: kGreen));
          if (provider.error != null) return Center(child: Text(provider.error!));

          final recipe = provider.selectedRecipe;
          if (recipe == null) return const Center(child: Text('Recipe not found'));

          return CustomScrollView(
            slivers: [
              // ── Hero Image App Bar ──
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Image.network(recipe.image, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: kGreen.withOpacity(0.2),
                              child: const Icon(Icons.restaurant, size: 60, color: kGreen))),
                ),
              ),

              // ── Content ──
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(recipe.title,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

                      const SizedBox(height: 16),

                      // Quick stats row
                      Row(
                        children: [
                          _Stat(icon: Icons.timer_outlined,    label: '${recipe.readyInMinutes} mins'),
                          _Stat(icon: Icons.people_outline,    label: '${recipe.servings} servings'),
                          _Stat(icon: Icons.favorite_outline,  label: '${recipe.aggregateLikes} likes'),
                          _Stat(icon: Icons.health_and_safety_outlined, label: '${recipe.healthScore}%'),
                        ],
                      ),

                      const SizedBox(height: 24),
                      const Divider(),
                      const SizedBox(height: 12),

                      // Ingredients header
                      const Text('Ingredients',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),

                      // Ingredients list
                      ...recipe.ingredients.map((ingredient) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            const Icon(Icons.circle, size: 8, color: kGreen),
                            const SizedBox(width: 12),
                            Text(ingredient.name, style: const TextStyle(fontSize: 15)),
                          ],
                        ),
                      )).toList(),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Small stat chip ──
class _Stat extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Stat({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: kGreen, size: 20),
          const SizedBox(height: 4),
          Text(label, textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}