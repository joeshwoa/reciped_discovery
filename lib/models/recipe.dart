/// Recipe model used throughout the app.
/// This is intentionally simple for teaching purposes.
class Recipe {
  final String id;
  String name;
  String description;
  List<String> ingredients;
  String imageUrl;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.imageUrl,
    this.isFavorite = false,
  });

  Recipe copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? ingredients,
    String? imageUrl,
    bool? isFavorite,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      ingredients: ingredients ?? List<String>.from(this.ingredients),
      imageUrl: imageUrl ?? this.imageUrl,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'] as String,
      name: map['name'] as String,
      description: map['description'] as String,
      ingredients: (map['ingredients'] as List<dynamic>).cast<String>(),
      imageUrl: map['imageUrl'] as String,
      isFavorite: map['isFavorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'ingredients': ingredients,
        'imageUrl': imageUrl,
        'isFavorite': isFavorite,
      };
}
