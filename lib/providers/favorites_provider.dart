import 'package:flutter/foundation.dart';
import '../models/meal.dart';
import '../services/favorites_service.dart';

class FavoritesProvider extends ChangeNotifier {
  final _service = FavoritesService();
  List<Meal> _favorites = [];

  List<Meal> get favorites => List.unmodifiable(_favorites);

  bool isFavorite(String id) => _favorites.any((m) => m.id == id);

  Future<void> load() async {
    _favorites = await _service.load();
    notifyListeners();
  }

  Future<void> toggle(Meal meal) async {
    if (isFavorite(meal.id)) {
      _favorites.removeWhere((m) => m.id == meal.id);
    } else {
      _favorites.add(meal);
    }
    notifyListeners();
    await _service.save(_favorites);
  }
}