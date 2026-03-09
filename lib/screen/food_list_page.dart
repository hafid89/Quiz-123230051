import 'package:flutter/material.dart';
import 'package:quis_123230051/screen/food_detail_page.dart';
import 'package:quis_123230051/models/food_model.dart';

class FoodListPage extends StatelessWidget {
  final String? nama;
  final Function(Food) onBookmark;

  const FoodListPage({super.key, this.nama, required this.onBookmark});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food List'),
        backgroundColor: Colors.blueAccent,
        titleSpacing: 0,
        bottom: nama != null
            ? PreferredSize(
                preferredSize: const Size.fromHeight(30),
                child: Container(
                  width: double.infinity,
                  color: Colors.blue.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                  child: Text(
                    'Welcome, $nama!',
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ),
              )
            : null,
      ),
      body: ListView.builder(
        itemCount: dummyFoods.length,
        itemBuilder: (context, index) {
          final food = dummyFoods[index];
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
                  errorBuilder: (context, error, stackTrace) => Container(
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
                icon: const Icon(Icons.bookmark_border, color: Colors.blue),
                onPressed: () {
                  onBookmark(food);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${food.name} ditambahkan ke bookmark'),
                      duration: const Duration(seconds: 1),
                      backgroundColor: Colors.green,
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