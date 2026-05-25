class CategoryList {
  final String title;
  final String image;

  CategoryList({required this.title, required this.image});
}

List<CategoryList> categoryList = [
  CategoryList(title: "bavergas", image: "assets/category/bavergas.png"),
  CategoryList(title: "Egg", image: "assets/category/egg.png"),
  CategoryList(title: "Fruits", image: "assets/category/fruits.png"),
  CategoryList(title: "luandry", image: "assets/category/luandry.png"),
  CategoryList(title: "vegetables", image: "assets/category/vegatbels.png"),
];
