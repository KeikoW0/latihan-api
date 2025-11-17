import 'package:flutter/material.dart';
import 'package:latihan_api/models/food_model.dart';

class FoodDetailPage extends StatelessWidget {
  final Category category;

  const FoodDetailPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.strCategory), centerTitle: true),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                category.strCategoryThumb,
                width: double.infinity,
                height: 230,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            // CATEGORY NAME
            Text(
              category.strCategory,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // CATEGORY ID (opsional)
            Text(
              "ID Category: ${category.idCategory}",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 20),

            // DESCRIPTION
            Text(
              category.strCategoryDescription,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
