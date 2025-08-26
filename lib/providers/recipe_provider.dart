import 'package:flutter/foundation.dart';

import '../models/recipe.dart';
import '../services/recipe_service.dart';

/// RecipeProvider is the single source of truth for recipe state.
/// It fetches, exposes, and mutates data while notifying listeners.
class RecipeProvider extends ChangeNotifier {
  final RecipeService _service = RecipeService();

  List<Recipe> _items = [];
  bool _isLoading = false;

  List<Recipe> get items => List.unmodifiable(_items);
  bool get isLoading => _isLoading;

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    _items = await _service.fetchRecipes();
    _isLoading = false;
    notifyListeners();
  }

  Recipe? getById(String id) {
    try {
      return _items.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> toggleFavorite(String id) async {
    await _service.toggleFavorite(id);
    final index = _items.indexWhere((e) => e.id == id);
    if (index != -1) {
      _items[index] = _items[index].copyWith(
        isFavorite: !_items[index].isFavorite,
      );
      notifyListeners();
    }
  }

  Future<void> addRecipe(Recipe recipe) async {
    await _service.addRecipe(recipe);
    _items = [..._items, recipe];
    notifyListeners();
  }
}
