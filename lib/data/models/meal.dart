final class Meal {
  final String id;
  final String name;
  final String img;
  final String? cat;
  final String? area;
  final String? instructions;
  final String? youtubeLink;
  final List<String?>? ingredients;
  final List<String?>? measures;
  final String? urlSource;

  Meal({
    required this.id,
    required this.name,
    required this.img,
    this.cat,
    this.area,
    this.instructions,
    this.youtubeLink,
    this.ingredients,
    this.measures,
    this.urlSource,
  });

  factory Meal.fomJson(Map<String, dynamic> json) {
    final List<String?> ingredients = [];
    final List<String?> measures = [];
    for (int i = 1; i <= 20; i++) {
      if (json['strIngredient$i'].toString().trim().isNotEmpty) {
        ingredients.add(json['strIngredient$i']);
        measures.add(json['strMeasure$i']);
      }
    }
    return Meal(
      id: json['idMeal'],
      name: json['strMeal'],
      cat: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      img: json['strMealThumb'],
      youtubeLink: json['strYoutube'],
      ingredients: ingredients,
      measures: measures,
      urlSource: json['strSource'],
    );
  }
}
