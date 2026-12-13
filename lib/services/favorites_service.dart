import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/meal.dart';

class FavoritesService {
  static const _key = 'favorites';

  Future<List<Meal>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_key) ?? [];
    return raw
        .map((s) => Meal.fromStorage(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> save(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _key, meals.map((m) => jsonEncode(m.toJson())).toList());
  }
}