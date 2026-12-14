import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../models/meal.dart';
import '../providers/favorites_provider.dart';

class DetailScreen extends StatelessWidget {
  final Meal meal;

  const DetailScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isFav = context.watch<FavoritesProvider>().isFavorite(meal.id);
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 240,
              width: double.infinity,
              child: Image.network(meal.thumbnail, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(spacing: 8, children: [
            Chip(label: Text(meal.category)),
            Chip(label: Text(meal.area)),
          ]),
          const SizedBox(height: 12),
          Text('Ingredientes', style: text.titleLarge),
          ...meal.ingredients.map((i) => Text('• $i')),
          const SizedBox(height: 16),
          Text('Preparación', style: text.titleLarge),
          const SizedBox(height: 4),
          Text(meal.instructions),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: FilledButton.icon(
            onPressed: () => context.read<FavoritesProvider>().toggle(meal),
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            label: Text(isFav ? 'Quitar de favoritos' : 'Agregar a favoritos'),
          ),
        ),
      ),
    );
  }
}