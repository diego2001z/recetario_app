class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final List<String> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.ingredients,
  });

  /// Construye la receta desde el JSON de la API.
  factory Meal.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ing = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final qty = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (ing.isNotEmpty) {
        ingredients.add(qty.isEmpty ? ing : '$qty $ing');
      }
    }
    return Meal(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String? ?? 'Sin nombre',
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      thumbnail: json['strMealThumb'] as String? ?? '',
      ingredients: ingredients,
    );
  }

  /// Formato propio para guardar favoritos en el dispositivo.
  factory Meal.fromStorage(Map<String, dynamic> json) => Meal(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String,
        area: json['area'] as String,
        instructions: json['instructions'] as String,
        thumbnail: json['thumbnail'] as String,
        ingredients: List<String>.from(json['ingredients'] as List),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'area': area,
        'instructions': instructions,
        'thumbnail': thumbnail,
        'ingredients': ingredients,
      };
}