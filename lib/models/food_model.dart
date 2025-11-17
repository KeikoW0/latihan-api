import 'dart:convert';

// Jika API mengembalikan object FoodModel (categories: [...])
FoodModel foodModelFromJson(String str) => FoodModel.fromJson(json.decode(str));

String foodModelToJson(FoodModel data) => json.encode(data.toJson());

// =============================
// WRAPPER MODEL (API FORMAT)
// =============================
class FoodModel {
  List<Category> categories;

  FoodModel({required this.categories});

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      categories: List<Category>.from(
        json["categories"].map((x) => Category.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() => {
    "categories": List<dynamic>.from(categories.map((x) => x.toJson())),
  };
}

// =============================
// CATEGORY MODEL (API + SQLite)
// =============================
class Category {
  int? id; // ID lokal SQLite
  String idCategory;
  String strCategory;
  String strCategoryThumb;
  String strCategoryDescription;

  Category({
    this.id,
    required this.idCategory,
    required this.strCategory,
    required this.strCategoryThumb,
    required this.strCategoryDescription,
  });

  // ---------- API JSON → MODEL ----------
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      idCategory: json["idCategory"] ?? "",
      strCategory: json["strCategory"] ?? "",
      strCategoryThumb: json["strCategoryThumb"] ?? "",
      strCategoryDescription: json["strCategoryDescription"] ?? "",
    );
  }

  // ---------- MODEL → API JSON ----------
  Map<String, dynamic> toJson() => {
    "idCategory": idCategory,
    "strCategory": strCategory,
    "strCategoryThumb": strCategoryThumb,
    "strCategoryDescription": strCategoryDescription,
  };

  // ---------- SQLite MAP → MODEL ----------
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map["id"],
      idCategory: map["idCategory"],
      strCategory: map["strCategory"],
      strCategoryThumb: map["strCategoryThumb"],
      strCategoryDescription: map["strCategoryDescription"],
    );
  }

  // ---------- MODEL → SQLite MAP ----------
  Map<String, dynamic> toMap() => {
    "id": id,
    "idCategory": idCategory,
    "strCategory": strCategory,
    "strCategoryThumb": strCategoryThumb,
    "strCategoryDescription": strCategoryDescription,
  };
}
