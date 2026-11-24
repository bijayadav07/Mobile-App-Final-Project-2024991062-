import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  // 1. Fetch all categories
  static Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$baseUrl/categories.php'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }
    final data = jsonDecode(response.body);
    final List list = data['categories'] ?? [];
    return list.map((json) => Category.fromJson(json)).toList();
  }

  // 2. Fetch meals in one category
  static Future<List<Meal>> fetchMealsByCategory(String categoryName) async {
    final response = await http.get(
      Uri.parse('$baseUrl/filter.php?c=$categoryName'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load meals for category');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  // 3. Search meals by name
  static Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(Uri.parse('$baseUrl/search.php?s=$query'));
    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null) return [];
    return list.map((json) => Meal.fromJson(json)).toList();
  }

  // 4. Get full details of one meal by ID (since filter.php lacks ingredients/instructions)
  static Future<Meal?> fetchMealDetails(String idMeal) async {
    final response = await http.get(Uri.parse('$baseUrl/lookup.php?i=$idMeal'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }
    final data = jsonDecode(response.body);
    final List? list = data['meals'];
    if (list == null || list.isEmpty) return null;
    return Meal.fromJson(list.first);
  }
}
