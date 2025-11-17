import 'package:flutter/material.dart';
import 'package:latihan_api/controllers/food_controller.dart';
import 'package:latihan_api/models/food_model.dart';
import 'package:latihan_api/pages/food_detail_page.dart';
import 'package:latihan_api/pages/food_edit_page.dart';
import 'package:latihan_api/pages/mobile/food_mobile_page.dart';
import 'package:latihan_api/pages/widescreen/food_widescreen_page.dart';

class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  final FoodController controller = FoodController();

  bool isLoading = true;
  List<Category> categories = [];

  @override
  void initState() {
    super.initState();
    loadAll();
  }

  Future<void> loadAll() async {
    setState(() => isLoading = true);
    categories = await controller.loadData();
    setState(() => isLoading = false);
  }

  Future<void> _delete(Category cat) async {
    if (cat.id != null) {
      await controller.deleteCategory(cat.id!);
      await loadAll();
    }
  }

  Future<void> _goToEdit(Category? cat) async {
    bool? result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FoodEditPage(category: cat)),
    );

    if (result == true) {
      loadAll();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meal Categories"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _goToEdit(null),
          ),
        ],
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : categories.isEmpty
          ? const Center(child: Text("Tidak ada kategori."))
          : width < 600
          ? FoodMobilePage(
              categories: categories,
              onTap: (cat) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FoodDetailPage(category: cat),
                  ),
                );
              },
              onEdit: (cat) => _goToEdit(cat),
              onDelete: (id) {
                final cat = categories.firstWhere((c) => c.id == id);
                _delete(cat);
              },
            )
          : FoodWidescreenPage(
              categories: categories,
              onTap: (cat) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FoodDetailPage(category: cat),
                  ),
                );
              },
              onEdit: _goToEdit,
              onDelete: (id) {
                final cat = categories.firstWhere((c) => c.id == id);
                _delete(cat);
              },
            ),
    );
  }
}
