
import 'dart:convert';

import 'package:flutter_recipe/models/recipe.dart';
import 'package:http/http.dart' as http;

class RecipeService {
  static const String _apiKey = "d125a7ebb3a646ee8556028434cd3046";

  static const String _baseUrl = "https://api.spoonacular.com";

  //List of Recipes
  Future<List<Recipe>> getRecipes() async {
    final url = Uri.parse(
      "$_baseUrl/recipes/complexSearch"
          "?number=50"
          "&apiKey=$_apiKey",
    );

    final response = await http.get(url);

    if(response.statusCode != 200) {
      throw Exception("failed to load recipes");
    }

    final data = jsonDecode(response.body);

    final List recipes = data["results"];

    return recipes
        .map((recipe) => Recipe.fromJson(recipe))
        .toList();
  }

  // Search Recipes
  Future<List<Recipe>> searchRecipes(
         String query
      ) async {
    final url = Uri.parse(
      "$_baseUrl/recipes/complexSearch"
          "?query=$query"
          "&number=20"
          "&apiKey=$_apiKey",
    );
    final response = await http.get(url);

    if(response.statusCode != 200) {
      throw Exception("failed to load recipes");
    }

    final data = jsonDecode(response.body);

    final List recipes = data["results"];

    return recipes
        .map((recipe) => Recipe.fromJson(recipe))
        .toList();
  }

  // Recipe Detail
  Future<Map<String, dynamic>> getRecipeDetails(
      int recipeId,
      ) async {
    final url = Uri.parse(
      '$_baseUrl/recipes/$recipeId/information'
          '?apiKey=$_apiKey',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load recipe details',
      );
    }

    return jsonDecode(response.body);
  }
}