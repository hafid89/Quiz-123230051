import 'package:flutter/material.dart';
import 'package:quis_123230051/screen/bookmark_page.dart';
import 'package:quis_123230051/screen/food_list_page.dart';
import 'package:quis_123230051/models/food_model.dart';

class MainRoute extends StatefulWidget {
  final String nama;

  const MainRoute({super.key, required this.nama});

  @override
  State<MainRoute> createState() => _MainRouteState();
}

class _MainRouteState extends State<MainRoute> {
  int _selectedIndex = 0;
  late List<Widget> _pages;
  
  final List<Food> _bookmarkedFoods = [];

  void _addBookmark(Food food) {
    setState(() {
      bool exists = _bookmarkedFoods.any((f) => f.name == food.name);
      if (!exists) {
        _bookmarkedFoods.add(food);
      }
    });
  }

  void _removeBookmark(Food food) {
    setState(() {
      _bookmarkedFoods.removeWhere((f) => f.name == food.name);
    });
  }

  @override
  void initState() {
    super.initState();
    _pages = [
      // Halaman Food List
      FoodListPage(
        nama: widget.nama,
        onBookmark: _addBookmark,
      ),
      // Halaman Bookmark
      BookmarkPage(
        bookmarkedFoods: _bookmarkedFoods,
        onRemoveBookmark: _removeBookmark,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Foods',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookmark',
          ),
        ],
      ),
    );
  }
}