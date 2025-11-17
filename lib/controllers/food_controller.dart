import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:latihan_api/db_helper.dart';
import 'package:latihan_api/models/food_model.dart';

class FoodController {
  Future<List<Category>> loadData() async {
    List<Category> localData = await DatabaseHelper.instance
        .readAllCategories();

    if (localData.isEmpty) {
      try {
        final response = await http.get(
          Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
        );

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final List<dynamic> jsonList = data['categories'];

          List<Category> apiCategories = jsonList
              .map((json) => Category.fromJson(json))
              .toList();

          await DatabaseHelper.instance.insertBatch(apiCategories);

          localData = await DatabaseHelper.instance.readAllCategories();
        }
      } catch (e) {
        throw Exception("Error fetching API: $e");
      }
    }

    return localData;
  }

  Future<void> deleteCategory(int id) async {
    await DatabaseHelper.instance.delete(id);
  }

  Future<void> saveCategory(Category newCat, {bool isEdit = false}) async {
    if (isEdit) {
      await DatabaseHelper.instance.update(newCat);
    } else {
      await DatabaseHelper.instance.create(newCat);
    }
  }
}
