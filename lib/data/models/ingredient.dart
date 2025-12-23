final class Ingredient {
  final String name;
  final String desc;
  final String img;

  Ingredient({
    required this.name,
    this.desc = '',
    this.img =
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSA3ySEX1B7FeuCK9HMiYp3bkZldccHlu_Glw&s',
  });

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    if (json['strDescription'] == null) {
      return Ingredient(name: json['strIngredient'], img: json['strThumb']);
    } else if (json['strThumb'] == null) {
      return Ingredient(name: json['strIngredient']);
    }
    return Ingredient(
      name: json['strIngredient'],
      desc: json['strDescription'],
      img: json['strThumb'],
    );
  }
}
