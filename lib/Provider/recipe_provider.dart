import 'package:flutter/material.dart';
import 'package:flutter_recipe/models/recipe.dart';
import 'package:flutter_recipe/services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {
  final RecipeService _recipeService = RecipeService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<Recipe> _recipes = [];
  List<Recipe> get recipes => _recipes;

  String? _error;
  String? get error => _error;

  Recipe? _selectedRecipe;
  Recipe? get selectedRecipe => _selectedRecipe;

  // Load Home Recipes
  Future<void> fetchRecipes() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _recipes = await _recipeService.getRecipes();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Search Recipes
  Future<void> searchRecipes(String query) async {
    if (query.trim().isEmpty) {
      await fetchRecipes();
      return;
    }

    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _recipes = await _recipeService.searchRecipes(query);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear Search
  Future<void> clearSearch() async {
    await fetchRecipes();
  }

  // Recipe Details
  Future<void> fetchRecipeDetails(int recipeId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final data =
      await _recipeService.getRecipeDetails(
        recipeId,
      );

      _selectedRecipe =
          Recipe.fromJson(data);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}