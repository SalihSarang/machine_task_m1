class CategoryModel {
  final String categoryName;
  final String imagPath;
  final String? offerPercentage;

  CategoryModel({
    required this.categoryName,
    required this.imagPath,
    this.offerPercentage,
  });
}

List<CategoryModel> categoryList = [
  CategoryModel(
    categoryName: "Food Delivery",
    imagPath: "assets/category_img/food_deliver.png",
    offerPercentage: "10%",
  ),
  CategoryModel(
    categoryName: "Medicine",
    imagPath: "assets/category_img/medicine.png",
    offerPercentage: "10%",
  ),
  CategoryModel(
    categoryName: "Pet Supplies",
    imagPath: "assets/category_img/dashicons_pets.png",
    offerPercentage: "10%",
  ),
  CategoryModel(
    categoryName: "Gifts",
    imagPath: "assets/category_img/gifts.png",
  ),
  CategoryModel(categoryName: "Meat", imagPath: "assets/category_img/meat.png"),
  CategoryModel(
    categoryName: "Cosmetic",
    imagPath: "assets/category_img/cosmetic.png",
  ),
  CategoryModel(
    categoryName: "Stationary",
    imagPath: "assets/category_img/stationary.png",
  ),
  CategoryModel(
    categoryName: "Stores",
    imagPath: "assets/category_img/stores.png",
    offerPercentage: "10%",
  ),
];
