import 'package:flutter/material.dart';
import 'package:latihan_api/models/food_model.dart';

class FoodMobilePage extends StatelessWidget {
  final List<Category> categories;
  final Function(Category) onTap;
  final Function(Category) onEdit;
  final Function(int) onDelete;

  const FoodMobilePage({
    super.key,
    required this.categories,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final item = categories[index];
        return GestureDetector(
          onTap: () => onTap(item),
          child: Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(
                item.strCategoryThumb,
                width: 50,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.image_not_supported),
              ),
              title: Text(
                item.strCategory,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                item.strCategoryDescription,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => onEdit(item),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => onDelete(item.id!),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
