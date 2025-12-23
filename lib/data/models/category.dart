class Category {
  final String name;
  final String img;
  final String desc;

  Category({required this.name, required this.img, required this.desc});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['strCategory'],
      img: json['strCategoryThumb'],
      desc: json['strCategoryDescription'],
    );
  }
}
