import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Meal> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() async {
    final favs = await FavoritesStorage.getFavorites();
    setState(() {
      _favorites = favs;
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadFavorites(); // Refresh when navigating back from details
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Recipes')),
      body: _favorites.isEmpty
          ? const Center(
              child: Text(
                'No favorite recipes saved yet.',
                style: TextStyle(fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.8,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _favorites.length,
              itemBuilder: (context, index) {
                final meal = _favorites[index];
                return MealCard(
                  meal: meal,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealDetailScreen(mealId: meal.idMeal),
                      ),
                    );
                    _loadFavorites(); // Refresh state upon return
                  },
                );
              },
            ),
    );
  }
}
