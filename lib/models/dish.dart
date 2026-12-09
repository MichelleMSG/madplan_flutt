// Represents one meal returned by the backend.
class Dish {
  const Dish({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.meals,
    required this.vegan,
    required this.recipe,
  });

  final String id;
  final String name;
  final List<String> ingredients;
  final int meals;
  final bool vegan;
  final String recipe;

  // Converts the API's JSON fields into a typed Dish instance.
  factory Dish.fromJson(Map<String, dynamic> json) {
    final rawIngredients = json['Ingredients'];
    if (rawIngredients is! List ||
        rawIngredients.any((item) => item is! String)) {
      throw const FormatException(
        'Ingredienserne skal være angivet som en liste af tekster.',
      );
    }

    return Dish(
      id: json['Id'] as String,
      name: json['Name'] as String,
      ingredients: List<String>.from(rawIngredients),
      meals: json['Meals'] as int,
      vegan: json['Vegan'] as bool,
      recipe: json['Recipe'] as String,
    );
  }
}
