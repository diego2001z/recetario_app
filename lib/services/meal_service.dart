import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal.dart';

class MealService {
  static const _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Meal>> search(String query) async {
    final uri = Uri.parse(
        '$_base/search.php?s=${Uri.encodeQueryComponent(query)}');
    final res = await http.get(uri).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) {
      throw Exception('Error del servidor (${res.statusCode})');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final meals = data['meals'] as List<dynamic>?;
    if (meals == null) return [];
    return meals
        .map((m) => Meal.fromJson(m as Map<String, dynamic>))
        .toList();
  }
}