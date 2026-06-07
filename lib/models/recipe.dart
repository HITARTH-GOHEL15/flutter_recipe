import 'ingredient.dart';

class Recipe {
  final int id;
  final String title;
  final String image;
  final int readyInMinutes;
  final int servings;
  final bool vegetarian;
  final bool vegan;
  final double healthScore;
  final int aggregateLikes;
  final List<Ingredient> ingredients;

  Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.readyInMinutes,
    required this.servings,
    required this.vegetarian,
    required this.vegan,
    required this.healthScore,
    required this.aggregateLikes,
    required this.ingredients,
  });

  factory Recipe.fromJson(Map<String,dynamic> json) {
    return Recipe(
        id: json["id"],
        title: json["title"] ?? "",
        image: json["image"] ?? "",
        readyInMinutes: json["readyInMinutes"] ?? 0,
        servings: json["servings"] ?? 0,
        vegetarian: json["vegetarian"] ?? false,
        vegan: json["vegan"] ?? false,
        healthScore: (json["healthScore"] ?? 0).toDouble(),
        aggregateLikes: json["aggregateLikes"] ?? 0,
      ingredients: (json['extendedIngredients'] as List?)
          ?.map((e) => Ingredient.fromJson(e))
          .toList() ??
          [],
    );
  }
}