class Meal {
  final String idMeal;
  final String strMeal;
  final String? strCategory;
  final String? strArea;
  final String? strInstructions;
  final String strMealThumb;
  final String? strYoutube;
  final List<String> ingredients;

  Meal({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    required this.strMealThumb,
    this.strYoutube,
    required this.ingredients,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    // Collecting ingredients and measures dynamically from 1 to 20
    final List<String> collectedIngredients = [];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i'];
      final measure = json['strMeasure$i'];
      if (name != null && name.toString().trim().isNotEmpty) {
        final cleanMeasure = measure != null ? measure.toString().trim() : '';
        final cleanName = name.toString().trim();
        collectedIngredients.add(
          cleanMeasure.isNotEmpty ? '$cleanMeasure $cleanName' : cleanName,
        );
      }
    }

    return Meal(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strCategory: json['strCategory'],
      strArea: json['strArea'],
      strInstructions: json['strInstructions'],
      strMealThumb: json['strMealThumb'] ?? '',
      strYoutube: json['strYoutube'],
      ingredients: collectedIngredients,
    );
  }

  // Convert Meal to JSON for SharedPreferences storage
  Map<String, dynamic> toJson() => {
    'idMeal': idMeal,
    'strMeal': strMeal,
    'strCategory': strCategory,
    'strArea': strArea,
    'strInstructions': strInstructions,
    'strMealThumb': strMealThumb,
    'strYoutube': strYoutube,
    'ingredients': ingredients,
  };

  factory Meal.fromStoredJson(Map<String, dynamic> json) {
    return Meal(
      idMeal: json['idMeal'] ?? '',
      strMeal: json['strMeal'] ?? '',
      strCategory: json['strCategory'],
      strArea: json['strArea'],
      strInstructions: json['strInstructions'],
      strMealThumb: json['strMealThumb'] ?? '',
      strYoutube: json['strYoutube'],
      ingredients: List<String>.from(json['ingredients'] ?? []),
    );
  }
}
