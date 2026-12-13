import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';

class DetailScreen extends StatelessWidget {
  final Meal meal;

  const DetailScreen({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(meal.thumbnail, fit: BoxFit.cover),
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
    );
  }
}