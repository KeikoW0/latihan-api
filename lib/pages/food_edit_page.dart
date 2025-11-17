import 'package:flutter/material.dart';
import 'package:latihan_api/models/food_model.dart';
import 'package:latihan_api/controllers/food_controller.dart';

class FoodEditPage extends StatefulWidget {
  final Category? category;

  const FoodEditPage({super.key, this.category});

  @override
  State<FoodEditPage> createState() => _FoodEditPageState();
}

class _FoodEditPageState extends State<FoodEditPage> {
  final FoodController controller = FoodController();

  late TextEditingController titleController;
  late TextEditingController descController;
  late TextEditingController imgController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.category?.strCategory ?? '',
    );
    descController = TextEditingController(
      text: widget.category?.strCategoryDescription ?? '',
    );
    imgController = TextEditingController(
      text:
          widget.category?.strCategoryThumb ??
          "https://www.themealdb.com/images/category/beef.png",
    );
  }

  Future<void> _save() async {
    if (titleController.text.isEmpty) return;

    final newCat = Category(
      id: widget.category?.id,
      idCategory:
          widget.category?.idCategory ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      strCategory: titleController.text,
      strCategoryThumb: imgController.text,
      strCategoryDescription: descController.text,
    );

    await controller.saveCategory(newCat, isEdit: widget.category != null);

    Navigator.pop(context, true); // kembali dan reload
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category == null ? "Add Category" : "Edit Category"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Category Name"),
            ),
            TextField(
              controller: imgController,
              decoration: const InputDecoration(labelText: "Image URL"),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: "Description"),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _save, child: const Text("Save")),
          ],
        ),
      ),
    );
  }
}
