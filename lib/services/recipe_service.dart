import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/recipe.dart';

/// RecipeService backed by TheMealDB (free, no-auth public API).
/// Docs: https://www.themealdb.com/api.php
///
/// Notes:
/// - We fetch a list of meals using a default search query ("a") to get many items.
/// - We fetch a single meal with `lookup.php?i={id}`.
/// - Add and favorite remain local-only to keep the demo simple (API is read-only).
class RecipeService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';

  // Local cache for user-added recipes (since API is read-only)
  final List<Recipe> _localAdded = [];
  final Set<String> _localFavorites = {};

  String _sanitizeImageUrl(dynamic v) {
    final s = (v ?? '').toString().trim();
    if (s.isEmpty) return '';
    if (!(s.startsWith('http://') || s.startsWith('https://'))) return '';
    return s;
  }

  Future<List<Recipe>> fetchRecipes({String query = 'a'}) async {
    final uri = Uri.parse('$_base/search.php?s=$query');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) {
      throw Exception('Failed to load recipes (${resp.statusCode})');
    }
    final data = json.decode(resp.body) as Map<String, dynamic>;
    final meals = (data['meals'] as List?) ?? [];
    final apiRecipes = meals.map<Recipe>((m) => _mealToRecipe(m)).toList();

    // Merge API results with local additions, and apply favorites overlay
    final merged = [...apiRecipes, ..._localAdded].map((r) {
      final fav = _localFavorites.contains(r.id);
      return r.copyWith(isFavorite: fav ? true : r.isFavorite);
    }).toList();
    return merged;
  }

  Future<Recipe?> fetchRecipe(String id) async {
    // Check local additions first
    final local = _localAdded.where((r) => r.id == id).toList();
    if (local.isNotEmpty) return local.first;

    final uri = Uri.parse('$_base/lookup.php?i=$id');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) return null;
    final data = json.decode(resp.body) as Map<String, dynamic>;
    final meals = (data['meals'] as List?) ?? [];
    if (meals.isEmpty) return null;
    final recipe = _mealToRecipe(meals.first);
    final isFav = _localFavorites.contains(recipe.id);
    return recipe.copyWith(isFavorite: isFav ? true : recipe.isFavorite);
  }

  Future<void> addRecipe(Recipe recipe) async {
    // Keep additions local-only for this demo
    _localAdded.add(recipe);
  }

  Future<void> toggleFavorite(String id) async {
    if (_localFavorites.contains(id)) {
      _localFavorites.remove(id);
    } else {
      _localFavorites.add(id);
    }
  }

  Recipe _mealToRecipe(Map<String, dynamic> meal) {
    // Extract up to 20 ingredients + measures as TheMealDB defines
    final List<String> ingredients = [];
    for (int i = 1; i <= 20; i++) {
      final ing = (meal['strIngredient$i'] as String?)?.trim();
      final meas = (meal['strMeasure$i'] as String?)?.trim();
      if (ing != null && ing.isNotEmpty) {
        final line = (meas != null && meas.isNotEmpty) ? '$meas $ing' : ing;
        ingredients.add(line);
      }
    }

    return Recipe(
      id: (meal['idMeal'] ?? '').toString(),
      name: (meal['strMeal'] ?? '').toString(),
      description: (meal['strInstructions'] ?? '').toString(),
      ingredients: ingredients,
      imageUrl: _sanitizeImageUrl(meal['strMealThumb']),
      isFavorite: false,
    );
  }
}
