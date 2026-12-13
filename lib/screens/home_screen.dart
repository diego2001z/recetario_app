import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/meal_service.dart';
import '../widgets/error_view.dart';
import '../widgets/meal_card.dart';
import 'detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController(text: 'chicken');
  final _service = MealService();
  late Future<List<Meal>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.search(_controller.text);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _reload() {
    setState(() => _future = _service.search(_controller.text.trim()));
  }

  void _submit() {
    if (_formKey.currentState!.validate()) _reload();
  }

  String? _validate(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'Escribe un plato o ingrediente';
    if (text.length < 3) return 'Mínimo 3 caracteres';
    if (!RegExp(r'^[a-zA-ZáéíóúñÁÉÍÓÚÑ ]+$').hasMatch(text)) {
      return 'Solo letras y espacios';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            appBar: AppBar(
        title: const Text('Recetario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favoritos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FavoritesScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Form(
              key: _formKey,
              child: TextFormField(
                controller: _controller,
                validator: _validate,
                textInputAction: TextInputAction.search,
                onFieldSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: 'Buscar receta',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _submit,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return ErrorView(
                    message:
                        'No se pudieron cargar las recetas.\nRevisa tu conexión.',
                    onRetry: _reload,
                  );
                }
                final meals = snapshot.data ?? [];
                if (meals.isEmpty) {
                  return const Center(child: Text('Sin resultados'));
                }
                return ListView.builder(
                  itemCount: meals.length,
                  itemBuilder: (context, i) => MealCard(
                    meal: meals[i],
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(meal: meals[i]),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}