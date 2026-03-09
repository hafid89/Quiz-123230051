import 'package:flutter/material.dart';
import 'package:quis_123230051/screen/food_detail_page.dart';
import 'package:quis_123230051/models/food_model.dart';

class BookmarkPage extends StatelessWidget {
  final List<Food> bookmarkedFoods;
  final Function(Food) onRemoveBookmark;

  const BookmarkPage({
    super.key,
    required this.bookmarkedFoods,
    required this.onRemoveBookmark,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookmark'),
        backgroundColor: Colors.blueAccent,
      ),
      body: bookmarkedFoods.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bookmark_border,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada food yang dibookmark',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tambah food dari tab Foods',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: bookmarkedFoods.length,
              itemBuilder: (context, index) {
                final food = bookmarkedFoods[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        food.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(
                          width: 50,
                          height: 50,
                          color: Colors.grey[300],
                          child: const Icon(Icons.broken_image, size: 30),
                        ),
                      ),
                    ),
                    title: Text(
                      food.name,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(
                      '${food.category} • Rp${food.price} • ${food.calories} cal',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.bookmark_remove, color: Colors.red),
                      onPressed: () {
                        onRemoveBookmark(food);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${food.name} dihapus dari bookmark'),
                            duration: const Duration(seconds: 1),
                            backgroundColor: Colors.orange,
                          ),
                        );
                      },
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FoodDetailPage(food: food),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}